<?php

namespace App\Support;

/**
 * أدوات النص العربي (Dragon · بيت البرمجيات · MIT).
 *
 *   ArabicText::westernDigits('١٢٣٫٥')   // '123.5'
 *   ArabicText::normalize('أَحْمَـــد')     // 'احمد'  ← للبحث والمقارنة بس، مش للعرض
 *   ArabicText::searchKey('مدرسة')       // 'مدرسه'
 *   ArabicText::likePattern('50%_off')   // '%50\%\_off%' (بحث آمن)
 *   ArabicText::parseAmount('١٬٢٥٠٫٥٠') // '1250.50' أو null
 *
 * للبحث: خزّن عمود جانبي (مثلًا name_search = ArabicText::searchKey($name))
 * وابحث فيه بـ searchKey للكلمة، عشان «احمد» يلاقي «أحمد» و«مدرسة» يلاقي «مدرسه».
 */
final class ArabicText
{
    private const DIGITS = [
        '٠' => '0', '١' => '1', '٢' => '2', '٣' => '3', '٤' => '4',
        '٥' => '5', '٦' => '6', '٧' => '7', '٨' => '8', '٩' => '9',
        '۰' => '0', '۱' => '1', '۲' => '2', '۳' => '3', '۴' => '4',
        '۵' => '5', '۶' => '6', '۷' => '7', '۸' => '8', '۹' => '9',
        '٫' => '.', '٬' => ',',
    ];

    public static function westernDigits(string $text): string
    {
        return strtr($text, self::DIGITS);
    }

    /** توحيد للمقارنة والبحث: بدون تشكيل وتطويل، والألفات ألف، والياء والتاء المربوطة موحّدين. */
    public static function normalize(string $text): string
    {
        $text = self::westernDigits($text);
        // التشكيل وعلامات القرآن والتطويل
        $text = preg_replace('/[\x{0610}-\x{061A}\x{064B}-\x{065F}\x{0670}\x{06D6}-\x{06ED}\x{0640}]/u', '', $text) ?? $text;
        $text = strtr($text, [
            'أ' => 'ا', 'إ' => 'ا', 'آ' => 'ا', 'ٱ' => 'ا',
            'ى' => 'ي', 'ئ' => 'ي',
            'ؤ' => 'و',
            'ة' => 'ه',
        ]);
        $text = preg_replace('/\s+/u', ' ', $text) ?? $text;

        return mb_strtolower(trim($text));
    }

    public static function searchKey(string $text): string
    {
        return self::normalize($text);
    }

    /** نمط LIKE آمن: % و _ بالنص بيتعاملوا كأحرف عادية. */
    public static function likePattern(string $text): string
    {
        $escaped = str_replace(['\\', '%', '_'], ['\\\\', '\%', '\_'], self::searchKey($text));

        return '%'.$escaped.'%';
    }

    /**
     * مبلغ من إدخال المستخدم، كنص عشري (للحساب بـ BCMath أو كقروش)، أو null إذا مش صحيح.
     * بيقبل الأرقام العربية، والفاصلة العشرية العربية والنقطة، وفواصل الآلاف.
     */
    public static function parseAmount(string $input, int $scale = 2): ?string
    {
        $s = self::westernDigits(trim($input));
        $s = preg_replace('/[\s₪$]|JOD|ILS|USD|شيكل|دينار|دولار/u', '', $s) ?? '';

        if (preg_match('/^\d{1,3}(,\d{3})+(\.\d+)?$/', $s)) {
            $s = str_replace(',', '', $s);
        } elseif (preg_match('/^\d+,\d+$/', $s)) {
            $s = str_replace(',', '.', $s);
        }

        if (! preg_match('/^\d+(\.\d+)?$/', $s)) {
            return null;
        }

        [$int, $frac] = array_pad(explode('.', $s, 2), 2, '');
        if (strlen($frac) > $scale) {
            return null;
        }

        $int = ltrim($int, '0');

        return ($int === '' ? '0' : $int).($scale > 0 ? '.'.str_pad($frac, $scale, '0') : '');
    }
}
