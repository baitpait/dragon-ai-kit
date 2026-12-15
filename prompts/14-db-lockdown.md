# 14: تأمين قواعد البيانات على جهاز المبرمج (مرة وحدة لكل جهاز)

> **مين بينفّذ؟ الإنسان، مش الوكيل.** هاي أوامر بتغيّر صلاحيات MySQL، فلازم تنكتب بإيدك بالتيرمنال.
> الوكيل ممنوع ينفّذها (الحارس بيمنع `root`).
> الشرح الكامل: `security-intel/database-safety.md`.

## قبل كل إشي: نسخة احتياطية
```bash
mkdir -p ~/Backups
mysqldump -uroot -h127.0.0.1 -P3306 --all-databases --single-transaction --routines --events > ~/Backups/mysql-all-$(date +%F).sql
```

## MySQL / MariaDB

**1. كلمة سر لـ root** (إذا ما في). اختار كلمة قوية واحفظها بمدير كلمات السر، مش بملف:
```bash
mysql -uroot -h127.0.0.1 -P3306 -e "ALTER USER 'root'@'localhost' IDENTIFIED BY 'حط-كلمة-سر-قوية-هون';"
```

**2. حساب للوكلاء والاختبارات، صلاحياته بس على القواعد اللي اسمها بينتهي بـ `_test`:**
```bash
mysql -uroot -p -h127.0.0.1 -P3306 <<'SQL'
CREATE USER IF NOT EXISTS 'dragon_test'@'localhost' IDENTIFIED BY 'حط-كلمة-سر-ثانية';
CREATE USER IF NOT EXISTS 'dragon_test'@'127.0.0.1' IDENTIFIED BY 'نفس-كلمة-السر';
GRANT ALL PRIVILEGES ON `%\_test`.* TO 'dragon_test'@'localhost';
GRANT ALL PRIVILEGES ON `%\_test`.* TO 'dragon_test'@'127.0.0.1';
FLUSH PRIVILEGES;
SQL
```

**3. جرّب إنه محصور:**
```bash
mysql -udragon_test -p -h127.0.0.1 -e "SHOW DATABASES;"
```
لازم ما يطلع إلا قواعد `_test` (و `information_schema`). **إذا شفت قاعدة زبون، في غلط بالصلاحيات.**

**4. بكل مشروع:** بـ `.env.testing` أو `phpunit.xml`:
```
DB_DATABASE=<اسم-المشروع>_test
DB_USERNAME=dragon_test
DB_PASSWORD=...
```

## PostgreSQL

```bash
psql -U postgres <<'SQL'
CREATE ROLE dragon_test LOGIN PASSWORD 'حط-كلمة-سر';
-- لكل مشروع: قاعدة تجريبية صاحبها dragon_test
CREATE DATABASE myproject_test OWNER dragon_test;
-- امنع الاتصال بباقي القواعد
REVOKE CONNECT ON DATABASE postgres FROM PUBLIC;
SQL
```
ولكل قاعدة حقيقية: `REVOKE CONNECT ON DATABASE <اسمها> FROM PUBLIC;` وأعطِ الاتصال للمستخدمين الحقيقيين بس.

## نسخة احتياطية تلقائية يومية (ماك)

```bash
crontab -e
```
وضيف سطر (الساعة 2 بالليل). خلّي كلمة السر بملف `~/.my.cnf` صلاحيته 600، مش بالسطر:
```
0 2 * * * mysqldump --all-databases --single-transaction > ~/Backups/mysql-$(date +\%F).sql 2>/dev/null
```
واحذف النسخ الأقدم من 14 يوم كل فترة، أو انقلها لهارد خارجي. **النسخ لازم تكون بمكان ما بيوصله الوكيل.**

## بيانات الزباين على جهاز التطوير

- إذا مش لازم: **لا تحطها.**
- إذا لازم: نسخة **بأسماء وأرقام وإيميلات وهمية**، مش النسخة الحقيقية.
