#!/bin/bash
# قاعدة بيانات تجريبية معزولة بأمر واحد (Dragon · بيت البرمجيات · MIT).
#
# ليش: الحوادث اللي صارت كانت لما الوكيل جهّز القاعدة لحاله ووصل للسيرفر الحقيقي.
# هالسكربت بيعمل سيرفر منفصل بـ Docker، على منفذ غير منفذ السيرفر الأساسي،
# ببيانات بالذاكرة بس (بتختفي لما يسكّر)، وبمستخدم تجريبي صلاحياته على قاعدة الاختبار بس.
# ما بيستعمل root أبدًا، وما بيلمس أي سيرفر ثاني على الجهاز.
#
# الأوامر (من مجلد المشروع):
#   tools/test-db.sh up [mysql|postgres]   شغّل السيرفر المعزول (الافتراضي mysql)
#   نفس إصدار الإنتاج: DRAGON_PG_IMAGE=postgres:16 أو DRAGON_MYSQL_IMAGE=mysql:8.0 قبل الأمر
#   tools/test-db.sh check                 تأكد إنك على السيرفر المعزول، واعرض القواعد اللي فيه
#   tools/test-db.sh env [ملف]             اكتب إعدادات الاتصال لملف (الافتراضي .env.testing) بدون ما تطبع كلمة السر
#   tools/test-db.sh status                شو شغّال من سيرفرات Dragon
#   tools/test-db.sh down                  سكّر السيرفر (بيسأل الإنسان أول)
#   tools/test-db.sh sqlite                البديل بدون Docker: SQLite بالذاكرة
#
# متغيرات: DRAGON_TESTDB_PORT (منفذ مختلف)، DRAGON_TESTDB_PROJECT (اسم مختلف للمشروع)

set -u
cmd="${1:-help}"; engine="${2:-mysql}"
project="${DRAGON_TESTDB_PROJECT:-$(basename "$PWD")}"
project="$(printf '%s' "$project" | tr 'A-Z' 'a-z' | tr -c 'a-z0-9_' '_' | sed 's/_*$//')"
[ -n "$project" ] || project="app"
state_dir="$HOME/.dragon/testdb"
state="$state_dir/$project.env"
db="${project}_test"
user="dragon_test"

say()  { printf '%s\n' "$*"; }
die()  { printf '⛔ %s\n' "$*" >&2; exit 1; }

need_docker() {
  command -v docker >/dev/null 2>&1 || die "Docker مش مركّب. تركيبه بدّه موافقة صاحب الجهاز. البديل بدون تركيب: tools/test-db.sh sqlite"
  docker info >/dev/null 2>&1 || die "Docker مركّب بس مش شغّال. شغّل Docker Desktop وجرّب مرة ثانية، أو استعمل: tools/test-db.sh sqlite"
}

load_state() { [ -f "$state" ] || die "ما في سيرفر تجريبي لمشروع «$project». شغّل أول: tools/test-db.sh up"; . "$state"; }

port_busy() {
  if command -v lsof >/dev/null 2>&1; then lsof -nP -iTCP:"$1" -sTCP:LISTEN >/dev/null 2>&1
  elif command -v nc >/dev/null 2>&1; then nc -z 127.0.0.1 "$1" >/dev/null 2>&1
  else (exec 3<>"/dev/tcp/127.0.0.1/$1") >/dev/null 2>&1; fi
}

case "$cmd" in
up)
  case "$engine" in mysql|postgres) ;; *) die "المحرك لازم يكون mysql أو postgres";; esac
  need_docker
  if [ "$engine" = mysql ]; then default_port=33999; main_port=3306; else default_port=54999; main_port=5432; fi
  port="${DRAGON_TESTDB_PORT:-$default_port}"
  case "$port" in ''|*[!0-9]*) die "المنفذ لازم يكون رقم";; esac
  [ "$port" = 3306 ] || [ "$port" = 5432 ] || [ "$port" = 3307 ] || [ "$port" = 5433 ] && die "المنفذ $port ممنوع: هو منفذ سيرفر حقيقي. اختار منفذ ثاني (مثلًا $default_port)."
  name="dragon-testdb-$project-$engine"
  if docker ps -a --format '{{.Names}}' | grep -qx "$name"; then
    say "السيرفر «$name» موجود. للحالة: tools/test-db.sh status"; exit 0
  fi
  port_busy "$port" && die "المنفذ $port مستعمل. ممكن يكون سيرفر ثاني. اختار منفذ ثاني: DRAGON_TESTDB_PORT=<منفذ> tools/test-db.sh up $engine"

  mkdir -p "$state_dir" && chmod 700 "$HOME/.dragon" "$state_dir" 2>/dev/null
  pass="$(LC_ALL=C tr -dc 'A-Za-z0-9' </dev/urandom | head -c 24)"
  [ ${#pass} -eq 24 ] || die "ما قدرت أولّد كلمة سر تجريبية"

  if [ "$engine" = mysql ]; then
    docker run -d --name "$name" --label dragon.testdb=1 --label dragon.project="$project" \
      -p "127.0.0.1:$port:3306" --tmpfs /var/lib/mysql:rw \
      -e MYSQL_RANDOM_ROOT_PASSWORD=yes -e MYSQL_DATABASE="$db" -e MYSQL_USER="$user" -e MYSQL_PASSWORD="$pass" \
      "${DRAGON_MYSQL_IMAGE:-mysql:8.4}" >/dev/null || die "ما زبط تشغيل السيرفر"
  else
    docker run -d --name "$name" --label dragon.testdb=1 --label dragon.project="$project" \
      -p "127.0.0.1:$port:5432" --tmpfs /var/lib/postgresql:rw \
      -e POSTGRES_DB="$db" -e POSTGRES_USER="$user" -e POSTGRES_PASSWORD="$pass" \
      "${DRAGON_PG_IMAGE:-postgres:18}" >/dev/null || die "ما زبط تشغيل السيرفر"
  fi
  umask 077
  printf 'ENGINE=%s\nNAME=%s\nPORT=%s\nDB=%s\nDBUSER=%s\nPASS=%s\n' "$engine" "$name" "$port" "$db" "$user" "$pass" > "$state"
  chmod 600 "$state"

  printf 'عم يستنى السيرفر يجهز'
  for _ in $(seq 1 60); do
    if [ "$engine" = mysql ]; then
      docker exec -e MYSQL_PWD="$pass" "$name" mysql -u"$user" -h127.0.0.1 -P3306 -e 'SELECT 1' >/dev/null 2>&1 && break
    else
      docker exec -e PGPASSWORD="$pass" "$name" psql -h 127.0.0.1 -p 5432 -U "$user" -d "$db" -c 'SELECT 1' >/dev/null 2>&1 && break
    fi
    printf '.'; sleep 2
  done; echo
  say "✅ جاهز: $engine معزول على 127.0.0.1:$port، القاعدة $db، المستخدم $user."
  say "   البيانات بالذاكرة بس، وبتختفي لما يسكّر. كلمة السر محفوظة بـ $state (ما بتنطبع)."
  say "   الخطوة الجاية: tools/test-db.sh check، وبعدها tools/test-db.sh env"
  ;;

check)
  need_docker; load_state
  docker ps --format '{{.Names}}' | grep -qx "$NAME" || die "السيرفر «$NAME» مش شغّال. شغّله: tools/test-db.sh up $ENGINE"
  label="$(docker inspect -f '{{ index .Config.Labels "dragon.testdb" }}' "$NAME" 2>/dev/null)"
  [ "$label" = 1 ] || die "«$NAME» مش سيرفر Dragon تجريبي. وقّف."
  bound="$(docker port "$NAME" 2>/dev/null | head -n1)"
  case "$bound" in 127.0.0.1:"$PORT"*|*"-> 127.0.0.1:$PORT") ;; *) die "المنفذ مش متطابق ($bound). وقّف وافحص.";; esac
  say "السيرفر: $NAME ($ENGINE) · 127.0.0.1:$PORT"
  if [ "$ENGINE" = mysql ]; then
    dbs="$(docker exec -e MYSQL_PWD="$PASS" "$NAME" mysql -N -u"$DBUSER" -h127.0.0.1 -P3306 -e 'SHOW DATABASES' 2>/dev/null)" || die "ما قدرت أتصل"
    system='^(information_schema|performance_schema)$'
  else
    dbs="$(docker exec -e PGPASSWORD="$PASS" "$NAME" psql -At -h 127.0.0.1 -p 5432 -U "$DBUSER" -d "$DB" -c 'SELECT datname FROM pg_database WHERE NOT datistemplate' 2>/dev/null)" || die "ما قدرت أتصل"
    system='^postgres$'
  fi
  say "القواعد اللي بيشوفها المستخدم التجريبي:"; printf '%s\n' "$dbs" | sed 's/^/  - /'
  bad="$(printf '%s\n' "$dbs" | grep -vE "$system" | grep -v '_test$' | grep -v '^$' || true)"
  [ -z "$bad" ] || die "في قواعد مش تجريبية: $bad. وقّف فورًا ولا تشغّل أي اختبار."
  say "✅ تمام: سيرفر معزول، وكل القواعد تجريبية."
  ;;

env)
  load_state
  file="${2:-.env.testing}"
  case "$file" in .env|.env.local|.env.production|.env.prod|*/.env|*/.env.production) die "ممنوع أكتب على $file. استعمل .env.testing";; esac
  if [ "$ENGINE" = mysql ]; then conn=mysql; else conn=pgsql; fi
  tmp="$(mktemp)"
  [ -f "$file" ] && grep -vE '^(DB_CONNECTION|DB_HOST|DB_PORT|DB_DATABASE|DB_USERNAME|DB_PASSWORD|DB_SOCKET|DB_URL)=' "$file" > "$tmp"
  printf 'DB_CONNECTION=%s\nDB_HOST=127.0.0.1\nDB_PORT=%s\nDB_DATABASE=%s\nDB_USERNAME=%s\nDB_PASSWORD=%s\nDB_SOCKET=\n' "$conn" "$PORT" "$DB" "$DBUSER" "$PASS" >> "$tmp"
  mv "$tmp" "$file"; chmod 600 "$file"
  say "✅ انكتبت إعدادات الاتصال بـ $file (كلمة السر ما انطبعت)."
  say "   $conn · 127.0.0.1:$PORT · $DB · $DBUSER"
  grep -qxF "$file" .gitignore 2>/dev/null || say "⚠️ زيد $file لـ .gitignore إذا مش موجود."
  say "   قبل الاختبارات بـ Laravel: php artisan config:clear"
  ;;

status)
  need_docker
  docker ps -a --filter label=dragon.testdb=1 --format 'table {{.Names}}\t{{.Status}}\t{{.Ports}}'
  ;;

down)
  need_docker; load_state
  say "رح ينسكّر وينحذف السيرفر التجريبي:"
  say "  - الحاوية: $NAME ($ENGINE، 127.0.0.1:$PORT)"
  say "  - بياناته بالذاكرة بس (قاعدة $DB التجريبية)، وبتروح معه."
  say "  - ملف الإعدادات: $state"
  say "ما في أي سيرفر أو قاعدة ثانية رح تتأثر."
  if [ ! -t 0 ]; then
    say "⛔ هاد قرار الإنسان. شغّل هالأمر بنفسك بالترمينال: tools/test-db.sh down"; exit 1
  fi
  printf 'اكتب «نعم» للتأكيد: '; read -r ans
  [ "$ans" = "نعم" ] || [ "$ans" = "yes" ] || { say "انلغى."; exit 0; }
  docker rm -f "$NAME" >/dev/null && rm -f "$state" && say "✅ انسكّر."
  ;;

sqlite)
  cat <<'EOF'
البديل بدون Docker: SQLite بالذاكرة (أسرع، وما بيلمس أي سيرفر).
بـ phpunit.xml (Laravel) جوا <php>:
    <env name="DB_CONNECTION" value="sqlite"/>
    <env name="DB_DATABASE" value=":memory:"/>
    <env name="DB_URL" value=""/>
وبعدين: php artisan config:clear && php artisan test
انتبه: SQLite بيختلف عن MySQL/PostgreSQL بأشياء (JSON، والتواريخ، والقيود). للاختبار الكامل استعمل: tools/test-db.sh up
EOF
  ;;

*)
  sed -n '2,20p' "$0" | sed 's/^# \{0,1\}//'
  ;;
esac
