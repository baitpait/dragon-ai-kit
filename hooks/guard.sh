#!/bin/bash
# حارس Dragon (بيت البرمجيات): يمنع Claude Code من تنفيذ أوامر خطيرة.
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

# 1b) قاعدة البيانات: ممنوع إنشاء قاعدة، وممنوع المستخدم root أو المستخدمين الكبار
#     (درس حقيقي: وكيل فحص أنشأ قاعدة على MySQL الأساسي بالغلط)
#     قاعدة اسمها فيه test مسموحة. وللتجاوز المقصود من الإنسان: DRAGON_ALLOW_DB_ADMIN=1
if [ "${DRAGON_ALLOW_DB_ADMIN:-0}" != "1" ]; then
  echo "$input" | grep -qiE 'create[[:space:]]+(database|schema)[[:space:]]+(if[[:space:]]+not[[:space:]]+exists[[:space:]]+)?[`"]?[a-z0-9_]*' \
    && ! echo "$input" | grep -qiE 'create[[:space:]]+(database|schema)[[:space:]]+(if[[:space:]]+not[[:space:]]+exists[[:space:]]+)?[`"]?[a-z0-9_]*test' \
    && block "إنشاء قاعدة بيانات (مسموح بس لقاعدة اسمها فيه test)"
  echo "$input" | grep -qiE '(mysql|mysqldump|mariadb|mysqladmin)[^|;&"]*([[:space:]]-u[[:space:]]*root|--user[= ]root)' && block "استعمال MySQL بالمستخدم root"
  echo "$input" | grep -qiE '(psql|pg_dump|pg_restore|createdb|dropdb)[^|;&"]*([[:space:]]-U[[:space:]]*postgres|--username[= ]postgres)' && block "استعمال PostgreSQL بالمستخدم postgres"
  echo "$input" | grep -qiE '(^|[[:space:]"])(createdb|mysqladmin[^|;&"]*[[:space:]]create)[[:space:]]' && block "إنشاء قاعدة بيانات"
  # العنوان أو الخيارات بمتغيّر (درس حقيقي: بـ zsh ما انقسم وراح للسيرفر الحقيقي)
  echo "$input" | grep -qiE '(^|[[:space:]"])(mysql|mysqldump|mariadb|mysqladmin|psql|pg_dump)[[:space:]]+\$[{A-Za-z_]' && block "خيارات الاتصال بمتغيّر. اكتب العنوان والمنفذ صريحين بالأمر (-h127.0.0.1 -P<المنفذ>)"
  # اتصال مباشر بملف socket (درس حقيقي: socket «معزول» طلع واصل للـ MySQL الحقيقي)
  echo "$input" | grep -qiE '(mysql|mysqldump|mariadb|mysqladmin|psql)[^|;&"]*([[:space:]]-S[[:space:]]*/|--socket[= ])' && block "اتصال مباشر بقاعدة بيانات عن طريق socket (استعمل حاوية أو SQLite، أو اطلب من الإنسان)"
fi

# 1c) اختبارات Laravel والإعدادات مخزّنة بالكاش = خطر تمسح القاعدة الحقيقية
if echo "$input" | grep -qiE '(artisan[[:space:]]+test|vendor/bin/(phpunit|pest)|(^|[[:space:]"])(phpunit|pest)([[:space:]]|"|$))'; then
  dir="${CLAUDE_PROJECT_DIR:-$PWD}"
  [ -f "$dir/bootstrap/cache/config.php" ] && block "تشغيل الاختبارات والإعدادات مخزّنة (bootstrap/cache/config.php). خلّي الإنسان يشغّل: php artisan config:clear"
fi

# 2) Git الخطير
echo "$input" | grep -qiE 'git[[:space:]]+push[^"]*([[:space:]]--force|[[:space:]]-f([[:space:]]|"|$))' && block "git push بالقوة"
echo "$input" | grep -qiE 'git[[:space:]]+reset[[:space:]]+--hard' && block "git reset --hard"
echo "$input" | grep -qiE 'git[[:space:]]+clean[[:space:]]+-[a-z]*f' && block "git clean -f"

# 3) صلاحيات مفتوحة
echo "$input" | grep -qiE 'chmod[[:space:]]+(-R[[:space:]]+)?777' && block "صلاحيات 777"

# 4) ملفات الأسرار: ممنوع تعديلها أو عرضها
echo "$input" | grep -qiE '"file_path"[[:space:]]*:[[:space:]]*"[^"]*\.env(\.(local|production|prod|development|dev|staging|test))?"' && block "تعديل ملف .env"
echo "$input" | grep -qiE '(cat|less|more|head|tail)[[:space:]]+[^"|;]*\.env(\.(local|production|prod|development|dev|staging|test))?([[:space:]]|"|$)' && block "عرض محتوى ملف .env"

# 5) مجلد كود الشركة الرئيسي: ممنوع الحذف أو النقل منه
PROTECTED="${DRAGON_PROTECTED:-BAITPAIT}"
echo "$input" | grep -qiE "(rm|mv|rmdir|unlink)[[:space:]][^\"]*${PROTECTED}" && block "حذف أو نقل داخل المجلد المحمي"

exit 0
