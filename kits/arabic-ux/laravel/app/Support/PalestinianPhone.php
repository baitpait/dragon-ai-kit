<?php

namespace App\Support;

/**
 * توحيد أرقام الجوال الفلسطينية (Dragon · بيت البرمجيات · MIT).
 *
 * كل هالأشكال نفس الرقم، وبتنحفظ بشكل واحد (E.164): +970590000001
 *   0590000001 · +970590000001 · 00970590000001 · 970590000001
 *   059 000 0001 · 059-000-0001 · ٠٥٩٠٠٠٠٠٠١ (أرقام عربية) · ۰۵۹۰۰۰۰۰۰۱ (فارسية)
 *
 * الاستعمال:
 *   PalestinianPhone::normalize($input)   // '+970590000001' أو null إذا مش صحيح
 *   PalestinianPhone::isValid($input)
 *   PalestinianPhone::local('+970590000001') // '0590000001' للعرض
 *
 * الجوال الفلسطيني: 059 (جوال) و 056 (أوريدو). وإذا بدك تقبل أرقام 972+،
 * مرّر $allowIsraeli = true.
 */
final class PalestinianPhone
{
    private const PS_PREFIXES = ['59', '56'];

    public static function normalize(?string $input, bool $allowIsraeli = false): ?string
    {
        if ($input === null) {
            return null;
        }

        $digits = ArabicText::westernDigits($input);
        $digits = preg_replace('/[\s\-\.\(\)\x{200E}\x{200F}\x{202A}-\x{202E}]/u', '', $digits) ?? '';

        if (str_starts_with($digits, '+')) {
            $digits = substr($digits, 1);
        } elseif (str_starts_with($digits, '00')) {
            $digits = substr($digits, 2);
        }

        if (! ctype_digit($digits)) {
            return null;
        }

        $country = '970';
        if (str_starts_with($digits, '970')) {
            $national = substr($digits, 3);
        } elseif ($allowIsraeli && str_starts_with($digits, '972')) {
            $country = '972';
            $national = substr($digits, 3);
        } elseif (str_starts_with($digits, '0')) {
            $national = substr($digits, 1);
        } else {
            $national = $digits;
        }

        $national = ltrim($national, '0');

        if (strlen($national) !== 9) {
            return null;
        }

        if ($country === '970' && ! in_array(substr($national, 0, 2), self::PS_PREFIXES, true)) {
            return null;
        }

        if ($country === '972' && $national[0] !== '5') {
            return null;
        }

        return '+'.$country.$national;
    }

    public static function isValid(?string $input, bool $allowIsraeli = false): bool
    {
        return self::normalize($input, $allowIsraeli) !== null;
    }

    public static function local(string $e164): string
    {
        return '0'.substr($e164, 4);
    }
}
