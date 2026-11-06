<?php

namespace App\Support;

/**
 * Phone helpers. Numbers are stored in international format without "+" (233241234567);
 * Ghana local formats (0241234567, 241234567, +233 24 123 4567, 00233...) are all accepted.
 */
class Phone
{
    public static function normalize(?string $phone, string $country = '233'): ?string
    {
        $digits = preg_replace('/\D/', '', (string) $phone);
        if ($digits === '') {
            return null;
        }
        if (str_starts_with($digits, '00')) {
            $digits = substr($digits, 2);
        }
        if (str_starts_with($digits, $country)) {
            return strlen($digits) === strlen($country) + 9 ? $digits : null;
        }
        if (str_starts_with($digits, '0') && strlen($digits) === 10) {
            return $country . substr($digits, 1);
        }
        if (strlen($digits) === 9) {
            return $country . $digits;
        }

        // Another country's number written in full international format.
        return strlen($digits) >= 11 && strlen($digits) <= 15 && !str_starts_with($digits, '0') ? $digits : null;
    }

    /** 233241234567 -> 0241234567 (Ghana, as people type it); other countries keep their full international form: +447911123456. */
    public static function local(?string $phone): string
    {
        $phone = (string) $phone;
        if (str_starts_with($phone, '233') && strlen($phone) === 12) {
            return '0' . substr($phone, 3);
        }

        return $phone === '' ? '' : '+' . $phone;
    }

    /** 233241234567 -> 024 123 4567 (Ghana) for display. */
    public static function pretty(?string $phone): string
    {
        $phone = (string) $phone;
        if (preg_match('/^233(\d{2})(\d{3})(\d{4})$/', $phone, $m)) {
            return "0{$m[1]} {$m[2]} {$m[3]}";
        }

        return $phone === '' ? '' : '+' . $phone;
    }
}
