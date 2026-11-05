<?php

namespace App\Support;

/**
 * Message length maths: GSM-7 text is 160 chars (153 per part when split); anything outside
 * the GSM alphabet (emoji, curly quotes...) switches the whole message to Unicode: 70 (67).
 */
class Sms
{
    public const MAX_PARTS = 6;

    private const GSM = "@£\$¥èéùìòÇ\nØø\rÅåΔ_ΦΓΛΩΠΨΣΘΞÆæßÉ !\"#¤%&'()*+,-./0123456789:;<=>?¡ABCDEFGHIJKLMNOPQRSTUVWXYZÄÖÑÜ§¿abcdefghijklmnopqrstuvwxyzäöñüà";
    private const GSM_EXT = "^{}\\[~]|€\f";

    public static function isGsm(string $text): bool
    {
        foreach (mb_str_split($text) as $ch) {
            if (!str_contains(self::GSM, $ch) && !str_contains(self::GSM_EXT, $ch)) {
                return false;
            }
        }

        return true;
    }

    public static function length(string $text): int
    {
        $len = 0;
        foreach (mb_str_split($text) as $ch) {
            $len += str_contains(self::GSM_EXT, $ch) ? 2 : 1;
        }

        return $len;
    }

    public static function parts(string $text): int
    {
        if ($text === '') {
            return 0;
        }
        if (self::isGsm($text)) {
            $len = self::length($text);

            return $len <= 160 ? 1 : (int) ceil($len / 153);
        }
        $len = mb_strlen($text);

        return $len <= 70 ? 1 : (int) ceil($len / 67);
    }

    /** Replace {placeholders}; unknown ones become blank so nobody receives a literal "{name}". */
    public static function render(string $template, array $values): string
    {
        $out = preg_replace_callback('/\{\s*([^{}]+?)\s*\}/', function ($m) use ($values) {
            $key = mb_strtolower(trim($m[1]));
            foreach ($values as $k => $v) {
                if (mb_strtolower((string) $k) === $key) {
                    return (string) $v;
                }
            }

            return '';
        }, $template);

        return trim(preg_replace('/[ \t]{2,}/', ' ', $out));
    }
}
