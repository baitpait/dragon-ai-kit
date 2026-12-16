# مكتبة الرسائل الجاهزة (عربي وإنجليزي)

> نصوص جاهزة لكل حالة. موجودة كمان كملف ترجمة لـ Laravel: `laravel/lang/ar/messages.php` و `laravel/lang/en/messages.php`.
> الكلمات اللي بتبلّش بـ `:` (مثل `:item`) بتنستبدل وقت العرض.

## القواعد
- **الرسالة بتحكي شو صار، وشو يعمل المستخدم بعدها.** مش «خطأ» وبس.
- **صادقة:** ممنوع «تم بنجاح» قبل ما العملية تخلص فعلًا.
- **لما النتيجة مش معروفة** (انقطع النت، الدفع تأخر): لا تحكي فشل ولا نجح. احكي وين يتأكد، و«لا تدفع مرة ثانية».
- **الخطأ مش ذنب المستخدم** إلا إذا هو فعلًا. «صار خطأ عنّا» أصدق من «حدث خطأ».
- **ما بتسرّب تفاصيل:** لا أسماء جداول ولا أخطاء برمجية. وبالدخول ونسيت كلمة السر: نفس الرسالة إذا الحساب موجود أو لا.
- **البيانات بتضل:** أي خطأ ما بيمسح اللي عبّاه المستخدم.
- **لغة بسيطة وقصيرة.** المصاري دايمًا مع العملة (₪ / $ / دينار).

| المفتاح | عربي | English |
| --- | --- | --- |
| **⏳ جاري التنفيذ** | | |
| `loading.default` | لحظة، عم نحمّل… | Loading… |
| `loading.saving` | عم نحفظ… | Saving… |
| `loading.sending` | عم نبعث… | Sending… |
| `loading.uploading` | عم نرفع الملف… :percent% | Uploading… :percent% |
| `loading.payment` | عم نأكد الدفع. لا تسكّر الصفحة ولا تدفع مرة ثانية. | Confirming your payment. Don't close this page or pay again. |
| `loading.slow` | أخذ وقت أكثر من العادة. لسا شغّالين عليه. | This is taking longer than usual. We're still working on it. |
| **✅ نجح** | | |
| `success.saved` | انحفظ. | Saved. |
| `success.created` | انضاف :item. | Added :item. |
| `success.updated` | انحفظت التعديلات على :item. | Changes to :item saved. |
| `success.deleted` | انحذف :item. | Deleted :item. |
| `success.deleted_undo` | انحذف :item. تراجع؟ | Deleted :item. Undo? |
| `success.sent` | انبعثت. رح يوصلك رد على :channel. | Sent. You'll get a reply by :channel. |
| `success.payment` | وصل الدفع: :amount. رقم العملية :reference. | Payment received: :amount. Reference :reference. |
| `success.booking` | انحجز :item بتاريخ :date. رقم الحجز :reference. | Booked :item on :date. Booking number :reference. |
| `success.uploaded` | انرفع الملف. | File uploaded. |
| **❔ النتيجة لسا مش معروفة** | | |
| `pending.payment` | لسا ما وصلنا تأكيد الدفع. لا تدفع مرة ثانية. رح نبعتلك لما يوصل، أو افحص من «طلباتي» بعد شوي. | We haven't received payment confirmation yet. Don't pay again. We'll notify you, or check "My orders" shortly. |
| `pending.review` | وصل طلبك وهو قيد المراجعة. رح يوصلك رد خلال :time. | Your request is under review. You'll hear back within :time. |
| `pending.unknown` | ما قدرنا نتأكد إذا العملية تمّت. افحص :place قبل ما تعيدها. | We couldn't confirm whether this went through. Check :place before trying again. |
| **❌ فشل** | | |
| `error.generic` | صار خطأ عنّا، مش منك. جرّب كمان شوي. إذا ضل، احكينا ومعك الرقم :reference. | Something went wrong on our side. Try again shortly. If it continues, contact us with reference :reference. |
| `error.network` | ما في اتصال بالإنترنت. البيانات اللي عبّيتها محفوظة، جرّب لما يرجع النت. | No internet connection. What you entered is kept; try again when you're back online. |
| `error.timeout` | العملية أخذت وقت طويل. افحص إذا تمّت قبل ما تعيدها. | This took too long. Check whether it went through before trying again. |
| `error.session_expired` | انتهت الجلسة. سجّل دخول مرة ثانية، والبيانات اللي عبّيتها رح تضل. | Your session expired. Sign in again; what you entered will be kept. |
| `error.forbidden` | ما عندك صلاحية تعمل هاد. إذا لازم يكون عندك، احكي مع :who. | You don't have permission to do this. If you should, contact :who. |
| `error.not_found` | :item مش موجود، أو انحذف. | :item doesn't exist or was deleted. |
| `error.form` | في :count خانات بدها تصليح. صلّحها وجرّب مرة ثانية. | There are :count fields to fix. Fix them and try again. |
| `error.duplicate_submit` | الطلب انبعث قبل. ما عملنا نسخة ثانية. | This was already submitted. We didn't create a duplicate. |
| `error.payment_failed` | ما زبط الدفع، وما انسحب منك إشي. جرّب بطاقة ثانية أو طريقة دفع ثانية. | Payment failed and you weren't charged. Try another card or payment method. |
| `error.upload_size` | الملف أكبر من المسموح (:max). صغّره أو اختار ملف ثاني. | The file is larger than allowed (:max). Shrink it or choose another file. |
| `error.upload_type` | نوع الملف مش مسموح. المسموح: :types. | This file type isn't allowed. Allowed: :types. |
| `error.too_many_attempts` | محاولات كثيرة. استنى :seconds ثانية وجرّب مرة ثانية. | Too many attempts. Wait :seconds seconds and try again. |
| `error.login` | الإيميل أو كلمة السر مش صحيحين. | Email or password is incorrect. |
| `error.reset_sent` | إذا الإيميل مسجّل عنّا، رح يوصلك رابط لتغيير كلمة السر. | If that email is registered, you'll receive a reset link. |
| **📭 شاشة فاضية** | | |
| `empty.first_use` | لسا ما في :items. ابدأ بـ «:action». | No :items yet. Start with ":action". |
| `empty.no_results` | ما لقينا نتائج لـ «:query». جرّب كلمة ثانية، أو شيل بعض الفلاتر. | No results for ":query". Try another word or remove some filters. |
| `empty.no_access` | ما عندك صلاحية تشوف :items. احكي مع :who. | You don't have access to :items. Contact :who. |
| `empty.load_failed` | ما قدرنا نحمّل :items. جرّب مرة ثانية. | We couldn't load :items. Try again. |
| **⚠️ تأكيد** | | |
| `confirm.delete` | متأكد بدك تحذف :item؟ | Delete :item? |
| `confirm.delete_permanent` | رح ينحذف :item نهائيًا، ومعه :related. ما في رجعة. اكتب «:word» للتأكيد. | This will permanently delete :item and :related. This can't be undone. Type ":word" to confirm. |
| `confirm.pay` | رح تدفع :amount لـ :to. أكمل؟ | You'll pay :amount to :to. Continue? |
| `confirm.leave` | في تعديلات ما انحفظت. بدك تطلع بدون حفظ؟ | You have unsaved changes. Leave without saving? |
| **🔘 أزرار** | | |
| `action.retry` | جرّب مرة ثانية | Try again |
| `action.undo` | تراجع | Undo |
| `action.cancel` | إلغاء | Cancel |
| `action.save` | احفظ | Save |
| `action.continue` | كمّل | Continue |
| `action.contact` | احكي معنا | Contact us |
