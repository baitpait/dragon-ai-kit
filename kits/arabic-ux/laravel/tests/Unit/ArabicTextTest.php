<?php

namespace Tests\Unit;

use App\Support\ArabicText;
use PHPUnit\Framework\Attributes\DataProvider;
use PHPUnit\Framework\TestCase;

/** سيناريوهات النص العربي والأرقام والمبالغ (Dragon). بيشتغل مع PHPUnit و Pest. */
class ArabicTextTest extends TestCase
{
    public function test_arabic_and_persian_digits(): void
    {
        $this->assertSame('0123456789', ArabicText::westernDigits('٠١٢٣٤٥٦٧٨٩'));
        $this->assertSame('0123456789', ArabicText::westernDigits('۰۱۲۳۴۵۶۷۸۹'));
        $this->assertSame('12.5', ArabicText::westernDigits('١٢٫٥'));
    }

    public static function sameSearch(): array
    {
        return [
            'همزة فوق' => ['أحمد', 'احمد'],
            'همزة تحت' => ['إسراء', 'اسراء'],
            'مدّة' => ['آمنة', 'امنه'],
            'تاء مربوطة' => ['مدرسة', 'مدرسه'],
            'ألف مقصورة' => ['مصطفى', 'مصطفي'],
            'تشكيل' => ['مُصْطَفَى', 'مصطفى'],
            'تطويل' => ['مـصـطـفـى', 'مصطفى'],
            'مسافات زيادة' => ['  بيت   البرمجيات ', 'بيت البرمجيات'],
            'إنجليزي كبير وصغير' => ['Bait PAIT', 'bait pait'],
        ];
    }

    #[DataProvider('sameSearch')]
    public function test_search_finds_both_spellings(string $a, string $b): void
    {
        $this->assertSame(ArabicText::searchKey($a), ArabicText::searchKey($b));
    }

    public function test_like_pattern_escapes_wildcards(): void
    {
        $this->assertSame('%50\%\_off%', ArabicText::likePattern('50%_off'));
        $this->assertSame('%%', ArabicText::likePattern(''));
    }

    public static function amounts(): array
    {
        return [
            'عادي' => ['120', '120.00'],
            'كسور' => ['120.5', '120.50'],
            'أرقام عربية وفاصلة عربية' => ['١٢٠٫٥', '120.50'],
            'فاصلة آلاف عربية' => ['١٬٢٥٠٫٥٠', '1250.50'],
            'فاصلة آلاف' => ['1,250.50', '1250.50'],
            'فاصلة كعشرية' => ['12,5', '12.50'],
            'مع عملة' => ['120 ₪', '120.00'],
            'مع كلمة شيكل' => ['120 شيكل', '120.00'],
            'أصفار بالأول' => ['007', '7.00'],
            'صفر' => ['0', '0.00'],
        ];
    }

    #[DataProvider('amounts')]
    public function test_amounts(string $input, string $expected): void
    {
        $this->assertSame($expected, ArabicText::parseAmount($input));
    }

    public static function badAmounts(): array
    {
        return [
            'فاضي' => [''],
            'سالب' => ['-5'],
            'كسور كثيرة' => ['10.999'],
            'أحرف' => ['12a'],
            'فاصلتين' => ['1.2.3'],
            'نص' => ['مية'],
        ];
    }

    #[DataProvider('badAmounts')]
    public function test_bad_amounts_rejected(string $input): void
    {
        $this->assertNull(ArabicText::parseAmount($input));
    }
}
