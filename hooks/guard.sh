#!/bin/bash
# حارس بيت البرمجيات: يمنع Claude Code من تنفيذ أوامر خطيرة.
# يعمل كـ PreToolUse hook. يقرأ طلب الأداة (JSON) من stdin.
# exit 0 = مسموح، exit 2 = ممنوع (والرسالة ترجع لـ Claude ليعرف السبب).

input="$(cat)"

block() {
  echo "⛔ ممنوع بواسطة حارس الشركة: $1. اطلب من المستخدم تنفيذها بنفسه إذا كانت ضرورية فعلاً." >&2
  exit 2
}

# 1) أوامر حذف وتدمير
echo "$input" | grep -qiE 'rm[[:space:]]+(-[a-z]*r[a-z]*f|-[a-z]*f[a-z]*r)[a-z]*[[:space:]]' && block "حذف مجلدات بالقوة (rm -rf)"
echo "$input" | grep -qiE 'drop[[:space:]]+(table|database|schema)' && block "حذف جدول أو قاعدة بيانات (DROP)"
echo "$input" | grep -qiE 'truncate[[:space:]]+(table[[:space:]]+)?[a-z_`"]' && block "تفريغ جدول (TRUNCATE)"
echo "$input" | grep -qiE 'migrate:(fresh|reset|rollback)|db:(wipe|drop|reset)|prisma[[:space:]]+migrate[[:space:]]+reset|--force-reset' && block "إعادة تهيئة أو مسح قاعدة البيانات"

# 2) Git الخطير
echo "$input" | grep -qiE 'git[[:space:]]+push[^"]*([[:space:]]--force|[[:space:]]-f([[:space:]]|"|$))' && block "git push بالقوة"
echo "$input" | grep -qiE 'git[[:space:]]+reset[[:space:]]+--hard' && block "git reset --hard"
echo "$input" | grep -qiE 'git[[:space:]]+clean[[:space:]]+-[a-z]*f' && block "git clean -f"

# 3) صلاحيات مفتوحة
echo "$input" | grep -qiE 'chmod[[:space:]]+(-R[[:space:]]+)?777' && block "صلاحيات 777"

# 4) ملفات الأسرار: ممنوع تعديلها أو عرضها
echo "$input" | grep -qiE '"file_path"[[:space:]]*:[[:space:]]*"[^"]*\.env(\.(local|production|prod|development|dev|staging|test))?"' && block "تعديل ملف .env"
echo "$input" | grep -qiE '(cat|less|more|head|tail)[[:space:]]+[^"|;]*\.env([[:space:]]|"|$)' && block "عرض محتوى ملف .env"

# 5) مجلد كود الشركة الرئيسي: ممنوع الحذف أو النقل منه
PROTECTED="${DRAGON_PROTECTED:-BAITPAIT}"
echo "$input" | grep -qiE "(rm|mv|rmdir|unlink)[[:space:]][^\"]*${PROTECTED}" && block "حذف أو نقل داخل المجلد المحمي"

exit 0
