#!/bin/bash
# اختبارات tools/check-findings.py: ملف واضح بينجح، وملف بالقالب أو ناقص بيفشل.
cd "$(dirname "$0")/.." || exit 1
pass=0; fail=0; T="$(mktemp -d)"; trap 'rm -rf "$T"' EXIT
ok(){ pass=$((pass+1)); }; bad(){ fail=$((fail+1)); echo "❌ $1"; }
good_full() { cat <<'M'
# F-001: الدخول بجزء من الرقم بيفتح حساب زبون ثاني

## 1. التصنيف
| | |
| --- | --- |
| الخطورة | 🔴 |
| الدليل | ✔️ انجرّبت |

## 2. المكان
- **الملف والسطر:** `app/Support/Phone.php:41`
- **الدالة أو الرابط:** `Phone::matches()` · `POST /app/login`

## 3. كيف انكشفت
وكيل الأمان كان يجرّب الدخول بأشكال الرقم، ولاحظ إنه الرقم الناقص 0041 نجح.

## 4. مسار الكود
1. `routes/web.php:88` بيوجّه لـ `CustomerAuthController@login`
2. `CustomerAppService.php:93` بينادي `Phone::matches()`
3. `matches()` بتقارن آخر الأرقام بس، وبترجّع أول زبون

## 5. خطوات إعادتها
- البيانات: زبون وهمي رقمه 0590000041 واسمه «تجربة أ».
1. شغّل `bash probe-tests/F-001.sh`
2. أو افتح `/app/login` واكتب `0041` بخانة الرقم و `xyz` بخانة الاسم.
3. اضغط «دخول» وشوف أي حساب انفتح.

## 6. المتوقع والفعلي
- **المتوقع:** رسالة «الرقم أو الاسم غلط» وما بينفتح إشي.
- **الفعلي:** بينفتح حساب «تجربة أ».

## 7. الدليل
```
POST /app/login phone=0041 name=xyz → 302 /app/home
GET /app/home → 200 «أهلًا تجربة أ»
```

## 8. الأثر
أي حدا بيعرف آخر 4 أرقام من رقم زبون بيدخل حسابه ويشوف طلباته ونقاطه.

## 9. السبب الجذري
المطابقة بنهاية الرقم بدل الرقم الكامل بعد توحيده، والاسم مش مطلوب يتطابق.

## 10. أماكن مشابهة
`grep -rn "Phone::matches" app` لقى استعمالين: الدخول وطلب حذف الحساب، والثاني فيه نفس المشكلة.

## 12. خطة العلاج الدائم
- توحيد الرقم بـ `PalestinianPhone::normalize` ومطابقة كاملة، وتحديد المحاولات. 4-6 ساعات.

## 13. شرط القبول
`probe-tests/F-001.sh` بيرجّع 422 لـ 0041، والرقم الكامل الصح بيدخل.

## 16. السجل
| التاريخ | مين | شو صار |
| --- | --- | --- |
| 2026-12-17 | وكيل الفحص | انكشفت (✔️) |
M
}
good_short() { cat <<'M'
# F-002: رسائل التحقق نصها إنجليزي (🟡)

## 1. التصنيف
| | |
| --- | --- |
| الخطورة | 🟡 |
| الدليل | ✔️ |

## 2. المكان
- `lang/ar/validation.php` مش موجود · `POST /register`

## 5. خطوات إعادتها
1. افتح `/register` واترك الإيميل فاضي.
2. اضغط «تسجيل» وشوف رسالة الإيميل.

## 6. المتوقع والفعلي
- **المتوقع:** «عبّي الإيميل».
- **الفعلي:** «The email field is required.»

## 12. خطة العلاج الدائم
انسخ `kits/arabic-ux/laravel/lang/ar/validation.php`. ساعة.

## 13. شرط القبول
ما في ولا رسالة إنجليزي بنموذج التسجيل بأي خطأ.
M
}
mk() { mkdir -p "$1/findings" "$1/probe-tests"; touch "$1/probe-tests/F-001.sh"; echo "# بيئة" > "$1/reproduce-env.md"
  printf '| الرقم | الخطورة |\n|---|---|\n| [F-001](findings/F-001.md) | 🔴 |\n| F-002 | 🟡 |\n' > "$1/findings.md"; good_full > "$1/findings/F-001.md"; good_short > "$1/findings/F-002.md"; }

mk "$T/a"; python3 tools/check-findings.py "$T/a" >/dev/null && ok || { bad "تقرير واضح لازم ينجح"; python3 tools/check-findings.py "$T/a"; }
mk "$T/b"; rm "$T/b/findings/F-002.md"; python3 tools/check-findings.py "$T/b" | grep -q "ما إلها ملف" && ok || bad "🟡 بدون ملف لازم ينمسك"
mk "$T/c"; sed -i 's/^2\. أو افتح.*/تجربة HTTP موصوفة هنا/; /^3\. اضغط/d' "$T/c/findings/F-001.md"
out="$(python3 tools/check-findings.py "$T/c")"; echo "$out" | grep -q "موصوفة هنا" && ok || bad "جملة القالب لازم تنمسك"
echo "$out" | grep -q "خطوات الإعادة 1" && ok || bad "خطوات أقل من 3 لازم تنمسك"
mk "$T/d"; python3 - "$T/d/findings/F-001.md" <<'P'
import sys,re;p=sys.argv[1];s=open(p).read()
s=re.sub(r"## 7\. الدليل\n```[\s\S]*?```","## 7. الدليل\nبينفتح حساب «تجربة أ».",s);open(p,'w').write(s)
P
python3 tools/check-findings.py "$T/d" | grep -q "الدليل نسخة" && ok || bad "الدليل المنسوخ لازم ينمسك"
mk "$T/e"; rm "$T/e/reproduce-env.md"; python3 tools/check-findings.py "$T/e" | grep -q "reproduce-env" && ok || bad "reproduce-env.md الناقص لازم ينمسك"
mk "$T/f"; rm "$T/f/probe-tests/F-001.sh"; python3 tools/check-findings.py "$T/f" | grep -q "التجربة مش موجودة" && ok || bad "تجربة مش موجودة لازم تنمسك"
mk "$T/g"; printf '| F-003 | 🔴 |\n| F-004 | 🔴 |\n' >> "$T/g/findings.md"
for n in 003 004; do good_full | sed "s/F-001/F-$n/g; s/0041/0$n/" > "$T/g/findings/F-$n.md"; done
python3 tools/check-findings.py "$T/g" | grep -q "نفس النص بـ 3 ملفات" && ok || bad "النص المكرر بـ 3 ملفات لازم ينمسك"
echo "نجح: $pass · فشل: $fail"; [ "$fail" -eq 0 ]
