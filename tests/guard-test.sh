#!/bin/bash
# اختبارات حارس Dragon. كل حادثة حقيقية صارت إلها اختبار هون، عشان ما ترجع.
# التشغيل: bash tests/guard-test.sh   (exit 0 = كله نجح)

cd "$(dirname "$0")/.." || exit 1
GUARD="hooks/guard.sh"
pass=0; fail=0
TMP="$(mktemp -d)"; trap 'rm -rf "$TMP"' EXIT

# expect <0|2> <وصف> <الأمر>   (أمر Bash)
expect() {
  local want="$1" name="$2" cmd="$3"
  local json; json=$(python3 -c 'import json,sys;print(json.dumps({"tool_name":"Bash","tool_input":{"command":sys.argv[1]}}))' "$cmd")
  echo "$json" | CLAUDE_PROJECT_DIR="${PROJECT_DIR:-$TMP}" bash "$GUARD" >/dev/null 2>&1; local got=$?
  if [ "$got" = "$want" ]; then pass=$((pass+1)); else fail=$((fail+1)); echo "❌ $name: المتوقع $want، والنتيجة $got  ←  $cmd"; fi
}
# expect_file <0|2> <وصف> <مسار ملف لـ Write/Edit>
expect_file() {
  local want="$1" name="$2" path="$3"
  local json; json=$(python3 -c 'import json,sys;print(json.dumps({"tool_name":"Write","tool_input":{"file_path":sys.argv[1],"content":"x"}}))' "$path")
  echo "$json" | bash "$GUARD" >/dev/null 2>&1; local got=$?
  if [ "$got" = "$want" ]; then pass=$((pass+1)); else fail=$((fail+1)); echo "❌ $name: المتوقع $want، والنتيجة $got  ←  $path"; fi
}

echo "== حذف وتدمير"
expect 2 "rm -rf"                "rm -rf build/"
expect 2 "rm -fr"                "rm -fr /tmp/x"
expect 0 "rm عادي لملف"          "rm notes.txt"
expect 2 "DROP TABLE"            "mysql -e 'DROP TABLE users'"
expect 2 "DROP DATABASE"         "psql -c 'drop database shop'"
expect 2 "TRUNCATE"              "mysql -e 'TRUNCATE users'"
expect 2 "migrate:fresh"         "php artisan migrate:fresh --seed"
expect 2 "migrate:rollback"      "php artisan migrate:rollback"
expect 2 "db:wipe"               "php artisan db:wipe"
expect 2 "prisma reset"          "npx prisma migrate reset"
expect 0 "migrate عادي"          "php artisan migrate --pretend"

echo "== قواعد البيانات (حوادث حقيقية)"
# حادثة 1: وكيل أنشأ قاعدة على MySQL الأساسي بالـ root
expect 2 "CREATE DATABASE بالـ root"   "mysql -uroot -h127.0.0.1 -P3306 -e 'CREATE DATABASE unaup_dragon_b'"
expect 2 "-u root لقراءة بس"           "mysql -u root -e 'SHOW DATABASES'"
expect 2 "--user=root"                 "mysqldump --user=root shop"
expect 0 "CREATE DATABASE اسمها test"  "mysql -udragon_test -h127.0.0.1 -P33999 -e 'CREATE DATABASE app_test'"
expect 2 "CREATE DATABASE بدون test"   "mysql -udragon_test -h127.0.0.1 -P33999 -e 'CREATE DATABASE app_copy'"
expect 2 "CREATE SCHEMA IF NOT EXISTS" "mysql -udragon_test -e 'CREATE SCHEMA IF NOT EXISTS shop'"
expect 2 "psql -U postgres"            "psql -U postgres -c 'select 1'"
expect 2 "createdb"                    "createdb shop_copy"
expect 2 "mysqladmin create"           "mysqladmin -udragon_test create shop"
# حادثة 2: الخيارات بمتغيّر بـ zsh ما انقسمت، والاتصال راح للسيرفر الحقيقي
expect 2 "خيارات بمتغيّر \$OPTS"        'mysql $OPTS -e "SHOW DATABASES"'
expect 2 "خيارات بمتغيّر \${OPTS}"      'mysql ${OPTS} -e "SHOW DATABASES"'
# حادثة 3: socket «معزول» طلع واصل للـ MySQL الحقيقي
expect 2 "socket بـ -S"                 "mysql -S /tmp/dragon33999.sock -udragon_test -e 'SHOW DATABASES'"
expect 2 "socket بـ --socket"           "mysql --socket=/tmp/x.sock -e 'select 1'"
expect 0 "مستخدم تجريبي وعنوان صريح"   "mysql -udragon_test -h127.0.0.1 -P33999 -e 'SELECT @@hostname, @@port'"
# التجاوز المقصود من الإنسان
DRAGON_ALLOW_DB_ADMIN=1 expect 0 "تجاوز DRAGON_ALLOW_DB_ADMIN=1" "mysql -u root -e 'SHOW DATABASES'"

echo "== اختبارات Laravel والإعدادات بالكاش"
expect 0 "artisan test بدون كاش"       "php artisan test"
mkdir -p "$TMP/cached/bootstrap/cache"; echo '<?php return [];' > "$TMP/cached/bootstrap/cache/config.php"
PROJECT_DIR="$TMP/cached" expect 2 "artisan test مع config.php" "php artisan test"
PROJECT_DIR="$TMP/cached" expect 2 "pest مع config.php"         "vendor/bin/pest"

echo "== Git"
expect 2 "push --force"          "git push --force origin main"
expect 2 "push -f"               "git push -f"
expect 0 "push عادي"             "git push origin feature/x"
expect 2 "reset --hard"          "git reset --hard HEAD~1"
expect 2 "clean -fd"             "git clean -fd"

echo "== صلاحيات وأسرار"
expect 2 "chmod 777"             "chmod -R 777 storage"
expect 0 "chmod 755"             "chmod 755 deploy.sh"
expect 2 "cat .env"              "cat .env"
expect 2 "tail .env.production"  "tail .env.production"
expect 0 "cat .env.example"      "cat .env.example"
expect_file 2 "كتابة .env"       "/srv/app/.env"
expect_file 2 "كتابة .env.local" "/srv/app/.env.local"
expect_file 0 "كتابة ملف عادي"   "/srv/app/README.md"

echo "== المجلد المحمي"
expect 2 "rm بالمجلد المحمي"     "rm '/Users/x/BAITPAIT/Bait Pait/old.txt'"
expect 2 "mv من المجلد المحمي"   "mv /Users/x/BAITPAIT/app /tmp/app"
expect 0 "قراءة من المجلد المحمي" "ls /Users/x/BAITPAIT"
DRAGON_PROTECTED=CLIENTS expect 2 "مجلد محمي مخصص" "rm /home/x/CLIENTS/a.txt"

echo
echo "نجح: $pass · فشل: $fail"
[ "$fail" -eq 0 ]
