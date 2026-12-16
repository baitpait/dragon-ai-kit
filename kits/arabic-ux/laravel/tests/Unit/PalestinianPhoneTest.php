<?php

namespace Tests\Unit;

use App\Support\PalestinianPhone;
use PHPUnit\Framework\Attributes\DataProvider;
use PHPUnit\Framework\TestCase;

/** سيناريوهات الهاتف الفلسطيني (Dragon). بيشتغل مع PHPUnit و Pest. */
class PalestinianPhoneTest extends TestCase
{
    public static function sameNumber(): array
    {
        return [
            'محلي' => ['0590000001'],
            'دولي بـ +' => ['+970590000001'],
            'دولي بـ 00' => ['00970590000001'],
            'دولي بدون +' => ['970590000001'],
            'مسافات' => ['059 000 0001'],
            'شحطات' => ['059-000-0001'],
            'أقواس ونقاط' => ['(059) 000.0001'],
            'أرقام عربية' => ['٠٥٩٠٠٠٠٠٠١'],
            'أرقام فارسية' => ['۰۵۹۰۰۰۰۰۰۱'],
            'دولي بأرقام عربية' => ['+٩٧٠٥٩٠٠٠٠٠٠١'],
            'مسافات بالأول والآخر' => ['  0590000001  '],
            'علامة اتجاه مخفية' => ["\u{200E}+970590000001"],
            'صفر بعد مفتاح الدولة' => ['+9700590000001'],
        ];
    }

    #[DataProvider('sameNumber')]
    public function test_all_forms_become_one_number(string $input): void
    {
        $this->assertSame('+970590000001', PalestinianPhone::normalize($input));
    }

    public function test_ooredoo_056_is_valid(): void
    {
        $this->assertSame('+970560000001', PalestinianPhone::normalize('0560000001'));
    }

    public static function invalid(): array
    {
        return [
            'فاضي' => [''],
            'ناقص رقم' => ['059000000'],
            'زايد رقم' => ['05900000011'],
            'أحرف' => ['059abc0001'],
            'أرضي' => ['022220000'],
            'بادئة مش فلسطينية' => ['0520000001'],
            '972 بدون سماح' => ['+972520000001'],
            'رموز' => ['059*000#001'],
        ];
    }

    #[DataProvider('invalid')]
    public function test_invalid_numbers_are_rejected(string $input): void
    {
        $this->assertNull(PalestinianPhone::normalize($input));
        $this->assertFalse(PalestinianPhone::isValid($input));
    }

    public function test_israeli_numbers_only_when_allowed(): void
    {
        $this->assertSame('+972520000001', PalestinianPhone::normalize('+972520000001', allowIsraeli: true));
        $this->assertNull(PalestinianPhone::normalize('+972220000001', allowIsraeli: true));
    }

    public function test_local_display(): void
    {
        $this->assertSame('0590000001', PalestinianPhone::local('+970590000001'));
    }
}
