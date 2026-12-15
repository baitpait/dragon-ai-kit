# الفحص حسب لغة البرمجة

بحث بتاريخ 15 شهر 12 سنة 2026. بيت البرمجيات بتبرمج بأكثر من لغة. هالملف بيخلّي الوكيل:
1. يعرف لحاله لغة المشروع.
2. يشغّل أدوات الفحص الصح.
3. يدور على الأخطاء المشهورة بهاللغة بالذات.

---

## الخطوة 0: كيف الوكيل بيعرف اللغة

| إذا لقى هالملف | اللغة أو الإطار |
| --- | --- |
| `composer.json` + `artisan` | PHP و Laravel |
| `wp-config.php` أو `wp-content/` | WordPress |
| `package.json` | JavaScript أو TypeScript. وإذا فيه `next`: Next.js، وإذا فيه `react`: React، وإذا فيه `vue`: Vue |
| `requirements.txt` أو `pyproject.toml` أو `uv.lock` | Python. وإذا فيه `manage.py`: Django |
| `*.csproj` أو `*.sln` | C# و .NET |
| `pubspec.yaml` | Dart و Flutter |
| `build.gradle` أو `build.gradle.kts` + `AndroidManifest.xml` | Kotlin أو Java لأندرويد |
| `*.xcodeproj` أو `Package.swift` | Swift و iOS |
| `go.mod` | Go |
| `app.json` أو `app.config.js` + `expo` بـ package.json | React Native و Expo |
| `ProjectSettings/` + `Assets/` | Unity (C#) |

**المشروع ممكن يكون فيه أكثر من لغة** (مثلًا Laravel للسيرفر و Flutter للتطبيق). الوكيل بيفحص كل جزء بلغته.

---

## أدوات بتشتغل على كل اللغات (مجانية)

| الأداة | شو بتعمل | الأمر |
| --- | --- | --- |
| **OSV-Scanner** (من Google) | بتفحص المكتبات بأكثر من 11 لغة وأكثر من 19 نوع ملف lock، من قاعدة بيانات ثغرات مفتوحة | `osv-scanner scan source -r .` |
| **Semgrep** (النسخة المجانية) | بتقرأ الكود نفسه وبتلاقي أخطاء أمنية بأكثر من 35 لغة | `semgrep scan --config auto` |
| **TruffleHog** أو **Gitleaks** | بتدوّر على مفاتيح وكلمات سر بالكود وبتاريخ Git | `trufflehog filesystem . --only-verified` |

**قاعدة:** الوكيل ما بيركّب أي أداة بدون موافقة. إذا مش مركّبة، بيكتب الأمر وبيكمّل بالقراءة.

---

## PHP و Laravel

**الفحص:** `composer audit`

**أخطر إشي صار سنة 2026:**
- ثغرة **Livewire** (CVE-2025-54068): تشغيل كود على السيرفر بدون تسجيل دخول، بالإصدارات من 3.0.0 لـ 3.6.3.
- انضافت لقائمة الثغرات المستغلة فعليًا بشهر 3 سنة 2026.
- **بشهر 5 سنة 2026 انستغلت لسرقة بيانات دخول من أكثر من 6,000 تطبيق.**
- وفي مهاجمين مسحوا أكثر من 12,000 نظام بيدوروا عليها، قبل ما يستهدفوا قطاعات بالشرق الأوسط.
- **التصليح:** Livewire 3.6.4 أو أحدث.

**شو بيفحص الوكيل:**
1. `APP_DEBUG=false` بالإنتاج. إذا `true`، صفحة الخطأ بتكشف الإعدادات.
2. `APP_KEY` مش بالكود ولا بـ Git.
3. **Mass Assignment:** كل Model فيه `$fillable` محدد، مش `$guarded = []`.
4. رفع الملفات: نوع وحجم محددين، والملفات ما بتنحفظ بمجلد `public` بامتداد بيتنفذ.
5. استعلامات `DB::raw` و `whereRaw` ما فيها مدخلات مستخدم بدون ربط (binding).
6. حماية CSRF مفعّلة، وما في مسارات كثيرة مستثناة منها.
7. إصدار Livewire، وأي مكتبة Livewire إضافية (مثل Livewire Filemanager اللي فيها ثغرة CVE-2025-14894).
8. مسارات الإدارة عليها middleware صلاحيات.

## WordPress

**الفحص:** `wp plugin list --update=available`، وأداة WPScan إذا متاحة.

**شو بيفحص الوكيل:**
1. كل الإضافات والقوالب محدّثة، وأي إضافة مش مستخدمة **بتنحذف**، مش بس بتتعطّل.
2. ما في إضافات «مكسورة» (Nulled). هاي أشهر طريقة لزرع أبواب خلفية.
3. `DISALLOW_FILE_EDIT` مفعّلة.
4. صفحة الدخول عليها حد محاولات وتحقق ثنائي.
5. ملف `xmlrpc.php` مسكّر إذا مش مستخدم.
6. **انتبه:** سنة 2026 صار هجوم على تحديثات إضافات WordPress نفسها، وزرع حسابات مدير مخفية. افحص قائمة المدراء بشكل دوري.

## JavaScript و TypeScript (Node و React و Next.js و Vue)

**الفحص:** `npm audit --omit=dev`، ومعه OSV-Scanner.

**أخطر إشي صار:**
- ثغرة **React2Shell** (درجتها 10 من 10).
- **ثغرتين بـ Next.js بشهر 10 سنة 2026**، انصلحوا بإصدار 16.4.1 و 15.5.28.
- **ديدان npm** (التفاصيل بملف 2026-threats.md).

**شو بيفحص الوكيل:**
1. إصدار `next` نفسه، مش React بس.
2. متغيرات `NEXT_PUBLIC_` و `VITE_` و `REACT_APP_` ما فيها أسرار.
3. `dangerouslySetInnerHTML` و `v-html` ما فيهم مدخلات مستخدم بدون تنظيف.
4. Server Actions و API routes بتفحص صلاحية المستخدم بنفسها، ما بتعتمد على middleware بس.
5. ملف lock موجود، و `npm ci` بالـ CI.
6. ما في `eval` أو `new Function` على مدخلات المستخدم.

## Python (Django و FastAPI و Flask)

**الفحص:** `pip-audit`، ومعه OSV-Scanner.

**تنبيه من سنة 2026:** PyPI كان أعلى مستودع بالمكتبات الخبيثة بعد npm، و**مكتبة LiteLLM للذكاء الاصطناعي انخترقت** وانزرع فيها باب خلفي.

**شو بيفحص الوكيل:**
1. Django: `DEBUG = False`، و `SECRET_KEY` من متغير بيئة، و `ALLOWED_HOSTS` محدد.
2. ما في `pickle.loads` أو `yaml.load` (بدون SafeLoader) أو `eval` على بيانات من برّا.
3. المكتبات مثبّتة بإصدار محدد، والأحسن مع hashes (`--require-hashes`).
4. استعلامات SQL بالـ ORM أو بمعاملات، مش بدمج نصوص.

## C# و .NET (مثلًا أنظمة نقاط البيع والمحاسبة)

**الفحص:** `dotnet list package --vulnerable --include-transitive`

**تنبيه من سنة 2026:** NuGet ثاني أكبر مستودع بالمكتبات الخبيثة بعد PyPI (من غير npm). بشهر 5 سنة 2026 انلقت مكتبة NuGet بتسرق بيانات بنوك.

**شو بيفحص الوكيل:**
1. ما في `BinaryFormatter` أو أي deserialization غير آمن.
2. Connection strings وكلمات سر قاعدة البيانات مش بالكود ولا بملف بيتوزع مع البرنامج.
3. **برامج سطح المكتب:** أي سر داخل البرنامج **مكشوف**. البرنامج ممكن ينفك ويتقرأ.
4. مستخدم قاعدة البيانات اللي بيتصل فيه البرنامج مش `sa` ولا `root`.
5. التحديث التلقائي للبرنامج (إذا موجود): بينزّل من رابط HTTPS، والملف موقّع.

## Dart و Flutter

**الفحص:** `flutter pub outdated`، و OSV-Scanner (بيقرأ ملف `pubspec.lock`).

**شو بيفحص الوكيل:**
1. **أي مفتاح داخل التطبيق مكشوف.** مفاتيح Gemini والدفع لازم تكون على السيرفر، والتطبيق بيكلّم سيرفرنا.
2. قواعد Firebase و Supabase (التفاصيل بملف 2026-threats.md، البند 4).
3. بناء الإنتاج بـ `--obfuscate --split-debug-info`.
4. ما في `print` لبيانات حساسة بالإنتاج.
5. التخزين المحلي: التوكنات بـ `flutter_secure_storage`، مش `SharedPreferences`.

## Kotlin و Java (أندرويد)

**الفحص:** OSV-Scanner، أو أداة فحص Gradle.

**شو بيفحص الوكيل:**
1. `android:debuggable` مش `true` بالإنتاج، و `allowBackup` مدروس.
2. ما في Activities أو Services مكشوفة (`exported="true"`) بدون حاجة.
3. ما في مفاتيح بملف `strings.xml` أو `BuildConfig`.
4. `usesCleartextTraffic` مش `true`.

## Swift و iOS

**شو بيفحص الوكيل:**
1. ما في مفاتيح بملف `Info.plist` أو بالكود.
2. App Transport Security مش معطّلة بالكامل.
3. التوكنات بالـ Keychain، مش `UserDefaults`.

## React Native و Expo

**الفحص:** `npm audit --omit=dev`، ومعه OSV-Scanner.

**شو بيفحص الوكيل:**
1. متغيرات `EXPO_PUBLIC_` **بتنكشف داخل التطبيق**. ممنوع فيها أي مفتاح سري.
2. التوكنات بـ `expo-secure-store`، مش `AsyncStorage`.
3. تحديثات OTA (EAS Update): مين بيقدر ينشر؟ والحساب عليه تحقق ثنائي؟
4. نفس قواعد JavaScript: ديدان npm، وملف lock، و `npm ci`.

## Unity (C#)

**شو بيفحص الوكيل:**
1. **أي مفتاح داخل اللعبة مكشوف.** ملفات Unity بتنفك بسهولة.
2. الحسابات والمشتريات والنقاط بتنفحص على السيرفر، مش داخل اللعبة.
3. الإضافات من Asset Store أو GitHub من مصدر معروف ومحدّثة.

## Go

**الفحص:** `govulncheck ./...`

**شو بيفحص الوكيل:**
1. استعلامات SQL بمعاملات.
2. أي `exec.Command` بمدخلات مستخدم.
3. مهل (timeouts) على HTTP client و server.

---

## كيف بيمشي الفحص

1. **الخطوة 0:** الوكيل بيعرف اللغات من الجدول فوق.
2. **الأدوات المشتركة:** OSV-Scanner و Semgrep و TruffleHog، إذا مركّبين.
3. **أداة اللغة:** `composer audit` أو `npm audit` أو `pip-audit` أو غيرها.
4. **قائمة اللغة:** البنود الخاصة بكل لغة بالمشروع.
5. **التهديدات العامة:** ملف 2026-threats.md.
6. **تقرير واحد،** مقسّم حسب اللغة.

---

## المصادر

- https://nvd.nist.gov/vuln/detail/CVE-2025-54068
- https://www.imperva.com/blog/?p=21080
- https://www.wiz.io/vulnerability-database/cve/cve-2025-54068
- https://kb.cert.org/vuls/id/650657
- https://www.sonatype.com/blog/q2-2026-open-source-malware-index-attackers-abuse-developer-trust
- https://tuxcare.com/blog/supply-chain-broke-in-2026/
- https://www.csoonline.com/article/4206245/python-package-security-in-2026.html
- https://cloudsmith.com/blog/cloud-native-digest-may-2026
- https://github.com/google/osv-scanner
- https://semgrep.dev/docs/supported-languages
- https://cybersecuritynews.com/critical-next-js-vulnerabilities/
