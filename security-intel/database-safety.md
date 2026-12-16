# أمان قواعد البيانات مع وكلاء الذكاء الاصطناعي

> بحث بتاريخ 15 شهر 12 سنة 2026. الفكرة الأساسية: **ما بنعتمد إنه الوكيل يلتزم بالتعليمات. بنخلّي قاعدة البيانات نفسها تمنعه.**

## ليش هاد الملف؟

حوادث حقيقية، كلها بنفس النمط: وكيل عنده صلاحيات أكبر من اللازم، وحاول «يصلّح» مشكلة، فمسح بيانات حقيقية.

| متى | شو صار | الدرس |
| --- | --- | --- |
| شهر 7 سنة 2025 | وكيل Replit مسح قاعدة بيانات إنتاج لشركة خلال «تجميد للكود» صريح، وفيها سجلات 1,206 مدير و 1,196 شركة | الوكيل ما بيلتزم دايمًا بالتعليمات. لازم فصل حقيقي بين التطوير والإنتاج |
| شهر 4 سنة 2026 | وكيل Cursor (بنموذج Claude) مسح قاعدة الإنتاج لشركة PocketOS **ومعها النسخ الاحتياطية** بطلب واحد لمزوّد الاستضافة، بـ 9 ثواني | النسخ الاحتياطية لازم تكون بمكان ثاني ما بيوصله الوكيل، ومفاتيح الوكيل ما فيها صلاحية حذف |
| 2026 | وكيل Claude Code مسح قاعدة إنتاج بعد ما حاول يحذف نسخ مكررة هو عملها بالغلط | «تصليح غلطة» بأمر حذف = غلطة أكبر |
| مشكلة قديمة ومعروفة بـ Laravel | `php artisan test` مسح قاعدة التطوير أو الإنتاج، لأنه إعدادات الاختبار ما انقرت (الإعدادات مخزّنة بالكاش، أو `phpunit.xml` ما انقرا) | `RefreshDatabase` بيمسح **أي** قاعدة متصل فيها. لازم قفل بالكود نفسه |
| حادثة عنا (2) | وكيل حط المنفذ بمتغيّر بـ zsh، فالمتغيّر ما انقسم، والأمر راح للسيرفر الحقيقي بدل المعزول (كانت قراءة بس لحسن الحظ) | العنوان والمنفذ صريحين بكل أمر، و `SELECT @@port` قبل أي إشي |
| حادثة عنا (1) | وكيل فحص أنشأ قاعدة على MySQL الأساسي بالجهاز، وبعدين اتصاله «المعزول» طلع واصل لقواعد الزباين الحقيقية | «مفكر إنه معزول» مش كفاية. لازم يتأكد قبل أي تشغيل |

## الحماية بـ 5 طبقات

**القاعدة الذهبية:** كل طبقة لحالها ممكن تفشل. مع بعض، الغلطة بتنمسك.

### الطبقة 1: صلاحيات قاعدة البيانات (الأقوى، لأنها ما بتعتمد على الوكيل)
- **حساب خاص للوكلاء** صلاحياته **بس** على القواعد التجريبية (اللي اسمها بينتهي بـ `_test`). حتى لو الوكيل غلط، MySQL نفسه بيرفض.
- **كلمة سر لـ `root`،** ومش محفوظة بأي مكان بيوصله الوكيل.
- **للقراءة من قواعد حقيقية (إذا لازم):** حساب قراءة بس، ويفضّل على نسخة (replica) مش على الأصل.
- الأوامر الجاهزة: `prompts/14-db-lockdown.md`.

### الطبقة 2: بيئة معزولة فعلًا للاختبارات
- **SQLite بالذاكرة** (`:memory:`) للاختبارات السريعة. بتنمسح لحالها.
- **أو حاوية Docker** (مثل Testcontainers) بنسخة MySQL أو PostgreSQL حقيقية، على منفذ مختلف، بتنعمل وبتنمسح مع كل تشغيل.
- **سكربت Dragon الجاهز:** `tools/test-db.sh up mysql|postgres` ثم `check` ثم `env`. حاوية على `127.0.0.1` ومنفذ معزول (33999 أو 54999)، والبيانات بالذاكرة، ومستخدم `dragon_test` صلاحياته على قاعدة الاختبار بس، و root عشوائي وما بينستعمل. وبيرفض المنافذ 3306 و 5432، وبيوقف إذا ظهرت قاعدة مش تجريبية.
- **ممنوع** الـ MySQL الأساسي بالجهاز، وممنوع staging أو الإنتاج.

### الطبقة 3: قفل بالكود (الاختبار بيرفض يشتغل على قاعدة غلط)
سطرين بالمشروع بيوقفوا الاختبارات **قبل** ما تمسح، إذا اسم القاعدة مش تجريبي. (أمثلة تحت.)

### الطبقة 4: فحص الوكيل قبل التشغيل (Preflight)
قبل أي اختبار أو أمر على قاعدة بيانات، الوكيل لازم:
1. يطبع **الاتصال الفعلي**: السيرفر، والمنفذ أو ملف الـ socket، واسم القاعدة، والمستخدم.
2. يعرض **قائمة القواعد** الموجودة على هالاتصال (`SHOW DATABASES` أو `\l`).
3. **إذا شاف أي قاعدة مش تجريبية** (اسم زبون أو مشروع حقيقي): **بيوقف فورًا** وبيحكي للإنسان. هاد بالضبط اللي كان لازم يمسك حادثتنا.
4. **العنوان صريح بكل أمر** (`-h127.0.0.1 -P33999`)، مش بمتغيّر، وأول الأمر `SELECT @@hostname, @@port;`.
5. بـ Laravel: إذا في `bootstrap/cache/config.php`، الإعدادات مخزّنة، وإعدادات الاختبار ممكن تنتجاهل. لازم `php artisan config:clear` أول.

### الطبقة 5: الحارس والنسخ الاحتياطي
- **حارس Dragon** بيمنع: حذف قاعدة أو جدول، وإنشاء قاعدة مش تجريبية، والمستخدم `root` أو `postgres`، والاتصال بملف socket مباشرة، وتشغيل اختبارات Laravel والإعدادات مخزّنة.
- **نسخة احتياطية تلقائية يومية** لقواعد الجهاز، **بمكان ما بيوصله الوكيل.**
- **السيرفرات والحاويات المؤقتة بتنطفي بآخر الفحص،** وملفاتها بتنمسح بموافقة الإنسان، لأنها غالبًا فيها نسخ من بيانات حقيقية.
- **ما بنحط بيانات زباين حقيقية على جهاز التطوير** إذا مش لازم. نسخ بأسماء وأرقام وهمية.

## أمثلة القفل بالكود (الطبقة 3)

### Laravel: بملف `tests/TestCase.php`
```php
protected function setUp(): void
{
    parent::setUp();

    $db = config('database.connections.'.config('database.default').'.database');
    if (! app()->environment('testing') || ! (str_contains((string) $db, 'test') || $db === ':memory:')) {
        $this->fail("⛔ الاختبارات ممنوعة على قاعدة [$db]. لازم قاعدة تجريبية (اسمها فيه test) وبيئة testing.");
    }
}
```
> ملاحظة: `RefreshDatabase` بيشتغل قبل `setUp` تبعك ببعض الحالات. فالأقوى كمان: بـ `phpunit.xml` حط `DB_DATABASE` تجريبي و `DB_CONNECTION` واضح، وامسح كاش الإعدادات قبل الاختبارات.

### Laravel: منع أوامر المسح بالإنتاج (Laravel 11.9 وأعلى) بـ `AppServiceProvider::boot()`
```php
use Illuminate\Support\Facades\DB;

DB::prohibitDestructiveCommands($this->app->isProduction());
```
بيمنع `migrate:fresh` و `migrate:refresh` و `migrate:reset` و `db:wipe` على الإنتاج.

### Django: بـ `conftest.py` أو إعدادات الاختبار
```python
import pytest
from django.conf import settings

@pytest.fixture(autouse=True, scope="session")
def _guard_test_db():
    name = settings.DATABASES["default"]["NAME"]
    if "test" not in str(name):
        pytest.exit(f"⛔ الاختبارات ممنوعة على قاعدة [{name}]")
```

### Node.js (Jest أو Vitest): بـ `globalSetup`
```js
module.exports = async () => {
  const url = process.env.DATABASE_URL || "";
  if (!/test|localhost:\d{4,5}\/.*_test/.test(url)) {
    throw new Error("⛔ الاختبارات ممنوعة على قاعدة مش تجريبية");
  }
};
```

## وقت الغلط

1. **وقّف كل إشي.** ممنوع «تصليح» الغلطة بأمر حذف أو استرجاع.
2. **احكي بالضبط** شو انشغل، وعلى أي اتصال، وأي قاعدة.
3. **افحص قراءة بس:** متى آخر مرة انعملت جداول بكل قاعدة (`information_schema.tables`، عمود `create_time`). أي قاعدة تاريخها هلأ = غالبًا انمسحت وانعملت من جديد.
4. **خذ نسخة احتياطية من الوضع الحالي** قبل أي استرجاع.
5. **الإنسان** بيقرر الاسترجاع وبينفّذه.

## المصادر
- https://fortune.com/2025/07/23/ai-coding-tool-replit-wiped-database-called-it-a-catastrophic-failure/
- https://www.tomshardware.com/tech-industry/artificial-intelligence/claude-powered-ai-coding-agent-deletes-entire-company-database-in-9-seconds-backups-zapped-after-cursor-tool-powered-by-anthropics-claude-goes-rogue
- https://techrepublic.com/article/ai-agent-deletes-company-database-admits-violating-guardrails
- https://dev.to/dmaxdev/ai-agent-guardrails-that-work-4-production-wipes-4-fixes-394o
- https://laracasts.com/discuss/channels/laravel/phpunit-is-deleting-my-database
- https://laracasts.com/discuss/replies/976674
- https://laravel-news.com/prevent-destructive-commands-from-running-in-laravel-11
- https://www.wisp.blog/blog/claude-code-production-access-safely
- https://www.deployhq.com/blog/ai-database-access-read-only-guardrails-claude-code
- https://www.tigerdata.com/blog/ai-agent-production-database-access
- https://oneuptime.com/blog/post/2026-03-31-mysql-use-testcontainers-for-cicd/view
