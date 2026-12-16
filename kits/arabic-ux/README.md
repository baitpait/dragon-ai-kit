# حزمة العربي والرسائل (Arabic UX kit)

ملفات جاهزة بتنسخها لأي مشروع، عشان المدخلات العربية والفلسطينية تشتغل صح، والرسائل تكون واضحة وصادقة. كلها مجرّبة باختبارات، ورخصتها MIT.

Ready-to-copy files for Arabic and Palestinian input handling and clear, honest UI messages. Tested, MIT licensed.

## شو فيها

| الملف | شو بيعمل |
| --- | --- |
| [`messages-catalog.md`](messages-catalog.md) | **مكتبة رسائل** بالعربي والإنجليزي لكل حالة: جاري التنفيذ، ونجح، والنتيجة مش معروفة، وفشل، وشاشة فاضية، وتأكيد |
| [`laravel/lang/ar/validation.php`](laravel/lang/ar/validation.php) | رسائل التحقق بالعربي **بلغة بسيطة**، لكل قواعد Laravel، مع أسماء الخانات بالعربي |
| [`laravel/lang/ar/messages.php`](laravel/lang/ar/messages.php) و [`en`](laravel/lang/en/messages.php) | نفس مكتبة الرسائل كملف ترجمة: `__('messages.pending.payment')` |
| [`laravel/app/Support/PalestinianPhone.php`](laravel/app/Support/PalestinianPhone.php) | بيوحّد الجوال الفلسطيني: `0590000001` و `+970590000001` و `00970...` والأرقام العربية، **كلهم رقم واحد** |
| [`laravel/app/Support/ArabicText.php`](laravel/app/Support/ArabicText.php) | الأرقام العربية، والبحث بالعربي (أحمد = احمد، مدرسة = مدرسه)، والبحث الآمن (`%` و `_`)، والمبالغ (`١٢٠٫٥` و `120 ₪`) |
| [`laravel/tests/Unit/`](laravel/tests/Unit) | 51 اختبار جاهز للأدوات اللي فوق |
| [`laravel/tests/Feature/ScenarioTemplateTest.php`](laravel/tests/Feature/ScenarioTemplateTest.php) | قوالب اختبار: الضغط مرتين، وتغيير الرقم بالرابط، والخطأ ما بيمسح المدخلات، ونفس الرقم بأشكال مختلفة، والبحث بالعربي، والدفع المعلّق |
| [`js/arabic.js`](js/arabic.js) | نفس الأدوات للواجهة و Node، ومعها تحويل الأرقام العربية وقت الكتابة |

## التركيب بمشروع Laravel

```bash
K=~/dragon-ai-kit/kits/arabic-ux/laravel
mkdir -p lang/ar lang/en app/Support tests/Unit tests/Feature
cp $K/lang/ar/*.php lang/ar/
cp $K/lang/en/messages.php lang/en/
cp $K/app/Support/*.php app/Support/
cp $K/tests/Unit/*.php tests/Unit/
cp $K/tests/Feature/ScenarioTemplateTest.php tests/Feature/
```

بعدها:
- بـ `.env`: `APP_LOCALE=ar`.
- **الجوال:** قبل الحفظ `PalestinianPhone::normalize($request->phone)`، وخلّي العمود `unique`.
- **البحث:** عمود جانبي `name_search` = `ArabicText::searchKey($name)`، وابحث فيه بـ `ArabicText::likePattern($q)`.
- **المبالغ:** `ArabicText::parseAmount($input)` بيرجّع نص عشري للحساب الدقيق، أو `null` إذا الإدخال مش صحيح.
- **الاختبارات:** شغّلها على قاعدة معزولة بس (SQLite بالذاكرة، أو [`tools/test-db.sh`](../../tools/test-db.sh)).

> إذا ملف بنفس الاسم موجود بالمشروع، **لا تستبدله.** قارن وادمج.

## مع Dragon
- `/dragon:inputs` (المجال 17) بيستعمل هالحزمة كمرجع للسيناريوهات والرسائل، وبيقترح نسخ الناقص منها.
- إضافة Dragon UX بتستعمل مكتبة الرسائل لما تكتب أو تراجع نصوص الواجهة بالعربي.
