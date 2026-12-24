<?php

namespace App\Support;

/** Just enough browser detection for the visitor pages. Order matters: Edge and Opera also say "Chrome". */
class UserAgent
{
    /** @return array{bot: bool, device: string, browser: string, os: string} */
    public static function parse(?string $ua): array
    {
        $ua = (string) $ua;
        $first = function (array $map) use ($ua) {
            foreach ($map as $pattern => $name) {
                if (preg_match("~{$pattern}~i", $ua)) {
                    return $name;
                }
            }

            return 'Other';
        };

        return [
            'bot' => $ua === '' || (bool) preg_match('~bot|crawl|spider|slurp|preview|facebookexternalhit|curl|wget|python|headless|monitor|scan|go-http|java/|okhttp|axios|postman~i', $ua),
            'device' => $first(['ipad|tablet|android(?!.*mobile)' => 'Tablet', 'mobi|iphone|android' => 'Phone', 'windows|macintosh|linux|cros' => 'Computer']),
            'browser' => $first(['edg' => 'Edge', 'opr/|opera' => 'Opera', 'samsungbrowser' => 'Samsung Internet', 'ucbrowser' => 'UC Browser', 'firefox|fxios' => 'Firefox', 'chrome|crios' => 'Chrome', 'safari' => 'Safari']),
            'os' => $first(['windows' => 'Windows', 'iphone|ipad' => 'iOS', 'android' => 'Android', 'mac os' => 'macOS', 'cros' => 'ChromeOS', 'linux' => 'Linux']),
        ];
    }
}
