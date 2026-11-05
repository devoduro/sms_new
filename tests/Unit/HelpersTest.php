<?php

namespace Tests\Unit;

use App\Support\Phone;
use App\Support\Sms;
use PHPUnit\Framework\Attributes\DataProvider;
use PHPUnit\Framework\TestCase;

class HelpersTest extends TestCase
{
    public static function phones(): array
    {
        return [
            ['0241234567', '233241234567'],
            ['024 123 4567', '233241234567'],
            ['+233241234567', '233241234567'],
            ['233241234567', '233241234567'],
            ['241234567', '233241234567'],
            ['00233241234567', '233241234567'],
            ['+44 7911 123456', '447911123456'],
            ['12345', null],
            ['', null],
            ['abc', null],
            ['02412345', null],
        ];
    }

    #[DataProvider('phones')]
    public function test_phone_normalisation(string $in, ?string $out): void
    {
        $this->assertSame($out, Phone::normalize($in));
    }

    public function test_pretty_phone(): void
    {
        $this->assertSame('024 123 4567', Phone::pretty('233241234567'));
    }

    public function test_sms_parts(): void
    {
        $this->assertSame(0, Sms::parts(''));
        $this->assertSame(1, Sms::parts(str_repeat('a', 160)));
        $this->assertSame(2, Sms::parts(str_repeat('a', 161)));
        $this->assertSame(2, Sms::parts(str_repeat('a', 306)));
        $this->assertSame(3, Sms::parts(str_repeat('a', 307)));
        // Unicode (emoji) switches to 70 / 67
        $this->assertSame(1, Sms::parts(str_repeat('é', 10) . '😀'));
        $this->assertSame(2, Sms::parts(str_repeat('a', 70) . '😀'));
        // GSM extension characters count double
        $this->assertSame(2, Sms::parts(str_repeat('{', 81)));
    }

    public function test_placeholders_are_filled_and_unknown_ones_blanked(): void
    {
        $out = Sms::render('Hi {first_name}, {Balance} due {nothing}!', ['first_name' => 'Ama', 'balance' => 'GHS 5']);
        $this->assertSame('Hi Ama, GHS 5 due !', $out);
    }
}
