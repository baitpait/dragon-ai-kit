#!/bin/bash
# الفحص السريع (Dragon · بيت البرمجيات · MIT): الأدوات بتشتغل لحالها، والوكيل بيقرأ النتيجة بس.
# بيوفّر توكن: بدل ما الوكيل يقرأ كل الملفات، بيقرأ ملف نتائج واحد ويفتح الكود بس وين في إشارة.
#
# الاستعمال (من مجلد المشروع):
#   bash ~/dragon-ai-kit/tools/quick-check.sh            كل المشروع
#   bash ~/dragon-ai-kit/tools/quick-check.sh --since <commit>   الملفات اللي تغيّرت من هالنسخة بس
#
# قراءة بس: ما بيعدّل إشي بالمشروع، وما بيشغّل الاختبارات (لأنها ممكن تلمس قاعدة بيانات).
# الاختبارات بتنشغّل بعد tools/test-db.sh check، بإيد الوكيل.
# النتيجة: ~/dragon-reports/<اسم-المشروع>/quick-check-<التاريخ>.md

set -u
since=""
[ "${1:-}" = "--since" ] && since="${2:-}"
project="$(basename "$PWD")"
out_dir="${DRAGON_REPORTS:-$HOME/dragon-reports}/$project"
mkdir -p "$out_dir" && chmod 700 "$out_dir" 2>/dev/null
out="$out_dir/quick-check-$(date +%Y-%m-%d).md"
have() { command -v "$1" >/dev/null 2>&1; }
sec() { printf '\n## %s\n\n' "$1" >> "$out"; }
code() { printf '```\n' >> "$out"; cat >> "$out"; printf '```\n' >> "$out"; }

{
  echo "# الفحص السريع: $project · $(date '+%Y-%m-%d %H:%M')"
  echo
  echo "> نتائج أدوات بس. أي إشارة هون لازم الوكيل يتأكد منها بالكود قبل ما تصير مشكلة بالفهرس."
} > "$out"

sec "النسخة"
if git rev-parse --git-dir >/dev/null 2>&1; then
  { echo "commit: $(git rev-parse --short HEAD) · الفرع: $(git rev-parse --abbrev-ref HEAD)"
    echo "تعديلات مش محفوظة: $(git status --porcelain | wc -l | tr -d ' ') ملف"; } | code
else
  echo "مش مشروع Git." | code
fi

files_scope() {
  if [ -n "$since" ] && git rev-parse --git-dir >/dev/null 2>&1; then
    git diff --name-only "$since"...HEAD 2>/dev/null; git status --porcelain | awk '{print $2}'
  else
    git ls-files 2>/dev/null || find . -type f -not -path './.git/*' -not -path './node_modules/*' -not -path './vendor/*'
  fi | sort -u
}
scope_list="$(files_scope)"

if [ -n "$since" ]; then
  sec "الملفات اللي تغيّرت من $since"
  echo "$scope_list" | head -300 | code
fi

sec "التقنيات"
{
  [ -f composer.json ] && echo "PHP/Composer: composer.json" && grep -oE '"(laravel/framework|php|backpack/crud|symfony/[a-z-]+)"\s*:\s*"[^"]+"' composer.json | head -8
  [ -f package.json ] && echo "Node: package.json"
  [ -f pubspec.yaml ] && echo "Flutter: pubspec.yaml"
  [ -f requirements.txt ] || [ -f pyproject.toml ] && echo "Python"
  find . -maxdepth 3 -name pubspec.yaml -not -path './vendor/*' -not -path './node_modules/*' 2>/dev/null | sed 's/^/تطبيق: /'
} | code

sec "ثغرات المكتبات"
if [ -f composer.lock ] && have composer; then
  (composer audit --no-interaction --format=plain 2>&1 | tail -40) | code
else echo "composer.lock أو composer مش موجود." | code; fi
if [ -f package-lock.json ] && have npm; then
  (npm audit --omit=dev 2>&1 | tail -25) | code
else echo "package-lock.json أو npm مش موجود." | code; fi

sec "أسرار محتملة بالملفات المتتبّعة (أماكن بس، بدون قيم)"
if have gitleaks; then
  (gitleaks detect --no-banner --redact -v 2>&1 | grep -E 'File:|Line:|RuleID:' | head -60) | code
else
  echo "$scope_list" | grep -vE '\.(png|jpe?g|gif|webp|ico|pdf|zip|lock|min\.js)$' \
    | xargs -r grep -nIlE '(AKIA[0-9A-Z]{16}|AIza[0-9A-Za-z_-]{35}|sk-[A-Za-z0-9]{20,}|ghp_[A-Za-z0-9]{36}|-----BEGIN [A-Z ]*PRIVATE KEY-----|(PASSWORD|SECRET|API_KEY)\s*=\s*[^\s$]{6,})' 2>/dev/null \
    | head -40 | code
  echo "(gitleaks مش مركّب: فحص بسيط بأنماط معروفة. أسماء الملفات بس.)" >> "$out"
fi

sec "ملفات ما لازم تكون بالـ Git"
(echo "$scope_list" | grep -E '(^|/)\.env($|\.)|\.(sql|sqlite|dump|bak|pem|key|p8|p12|jks|keystore)$' | grep -v '\.env\.example$' | head -40) | code

sec "إعدادات خطيرة"
{
  grep -nE '^APP_DEBUG\s*=\s*true' .env.example 2>/dev/null | sed 's/^/.env.example: /'
  echo "$scope_list" | grep -E '^config/.*\.php$' | xargs -r grep -nE "'debug'\s*=>\s*true" 2>/dev/null | head
  [ -f phpunit.xml ] && ! grep -qE 'DB_DATABASE.*(:memory:|_test)' phpunit.xml && echo "phpunit.xml ما بيحدد قاعدة اختبار: الاختبارات ممكن تشتغل على القاعدة المحلية الحقيقية"
} | code

sec "روابط API بدون حماية واضحة (Laravel)"
if [ -f routes/api.php ]; then
  (grep -nE "Route::(get|post|put|patch|delete)\(" routes/api.php | grep -vE "middleware|auth" | head -40) | code
  echo "(إشارة بس: الحماية ممكن تكون بمجموعة فوقها. الوكيل لازم يتأكد.)" >> "$out"
else echo "ما في routes/api.php." | code; fi

sec "حجم الكود"
(echo "$scope_list" | grep -E '\.(php|js|ts|tsx|vue|dart|py)$' | grep -vE '^(vendor|node_modules)/' | xargs -r wc -l 2>/dev/null | sort -rn | head -15) | code

sec "تقرير الفحص الموجود"
if [ -f "$out_dir/findings.md" ]; then
  python3 "$(dirname "$0")/check-findings.py" "$out_dir" 2>&1 | head -5 | code
else echo "ما في فحص قبل لهالمشروع." | code; fi

echo "✅ الفحص السريع: $out"
