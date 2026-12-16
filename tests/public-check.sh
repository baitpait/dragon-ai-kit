#!/bin/bash
# فحص نظافة الريبو العام: ما فيه أسرار، ولا ملفات بيئة، ولا تقارير فحص، ولا مسارات من أجهزتنا،
# ولا إيميلات أو أرقام غير بيانات الشركة. (أسماء الزبائن ما بتنكتب هون، لأنه الملف نفسه عام.)
# التشغيل: bash tests/public-check.sh   (exit 0 = نظيف)

cd "$(dirname "$0")/.." || exit 1
fail=0
bad() { echo "❌ $1"; fail=1; }
files() { git ls-files 2>/dev/null || find . -type f -not -path './.git/*'; }

# 1) ملفات ممنوعة
files | grep -E '(^|/)\.env($|\.)' | grep -v '\.env\.example$' | while read -r f; do echo "❌ ملف بيئة: $f"; done | grep . && fail=1
files | grep -iE '\.(sql|sqlite|db|dump|bak|pem|key|p12)$' | grep -v '^plugins/dragon-ux/skills/dragon-ux/knowledge/design\.db$' | grep . && bad "ملفات قواعد بيانات أو مفاتيح أو نسخ احتياطية (فوق)"
files | grep -E '(^|/)(dragon-reports|findings)/' | grep . && bad "تقارير فحص جوا الريبو (فوق)"

TEXT=$(files | grep -vE '\.(png|jpg|jpeg|gif|webp|ico|db|cjs)$')

# 2) أسرار ومفاتيح
echo "$TEXT" | xargs grep -nIE '(AKIA[0-9A-Z]{16}|AIza[0-9A-Za-z_-]{35}|sk-[A-Za-z0-9]{20,}|sk-ant-[A-Za-z0-9_-]{20,}|ghp_[A-Za-z0-9]{36}|github_pat_[A-Za-z0-9_]{20,}|xox[bpas]-[A-Za-z0-9-]{10,}|-----BEGIN [A-Z ]*PRIVATE KEY-----)' 2>/dev/null | grep . && bad "شكله مفتاح أو سر (فوق)"

# 3) مسارات من أجهزتنا (غير المجلد المحمي الافتراضي كمثال)
echo "$TEXT" | xargs grep -nIE '/Users/[A-Za-z0-9._-]+/' 2>/dev/null | grep -vE '/Users/(x|you|name|user|<[^>]+>)/' | grep . && bad "مسار من جهاز حقيقي (فوق)"

# 4) إيميلات وأرقام غير بيانات الشركة
echo "$TEXT" | xargs grep -noIE '[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}' 2>/dev/null \
  | grep -viE '@baitpait\.com|@example\.(com|org)|@x\.com|noreply|@users\.noreply\.github\.com|git@github\.com|@[a-z0-9.-]*\.(test|local|invalid)$' \
  | grep -vE ':[^:]*@(v?[0-9]|latest|types/|anthropic-ai/|modelcontextprotocol/)' | grep . && bad "إيميل مش للشركة (فوق)"
echo "$TEXT" | xargs grep -noIE '(\+|00)970[ -]?5[0-9]{8}' 2>/dev/null | grep -vE '970599814758|9705[0-9]0000+[0-9]' | grep . && bad "رقم هاتف مش للشركة (فوق)"

# 5) ملفات الإضافات صالحة
for j in .claude-plugin/plugin.json .claude-plugin/marketplace.json plugins/dragon-ux/.claude-plugin/plugin.json hooks/hooks.json; do
  python3 -c 'import json,sys;json.load(open(sys.argv[1]))' "$j" 2>/dev/null || bad "JSON مش صالح: $j"
done

# 6) رقم الإصدار نفسه بـ plugin.json و marketplace.json
v1=$(python3 -c 'import json;print(json.load(open(".claude-plugin/plugin.json"))["version"])')
v2=$(python3 -c 'import json;print([p for p in json.load(open(".claude-plugin/marketplace.json"))["plugins"] if p["name"]=="dragon"][0].get("version",""))')
[ "$v1" = "$v2" ] || bad "رقم إصدار Dragon مختلف: plugin.json=$v1 و marketplace.json=$v2"
grep -q "## \[$v1\]" CHANGELOG.md 2>/dev/null || bad "الإصدار $v1 مش مكتوب بـ CHANGELOG.md"

[ "$fail" -eq 0 ] && echo "✅ الريبو نظيف"
exit "$fail"
