<?php

namespace App\Services;

use PhpOffice\PhpSpreadsheet\IOFactory;

/** Reads the first sheet of a CSV / XLS / XLSX file into a header row plus associative data rows. */
class SpreadsheetReader
{
    public const MAX_ROWS = 50000;

    /** @return array{headers: string[], rows: array<int, array<string, string>>} */
    public static function read(string $path): array
    {
        $reader = IOFactory::createReaderForFile($path);
        if (method_exists($reader, 'setReadDataOnly')) {
            $reader->setReadDataOnly(true);
        }
        $sheet = $reader->load($path)->getActiveSheet();
        $data = $sheet->toArray(null, true, true, false);

        $headerRow = array_shift($data) ?? [];
        $headers = [];
        foreach ($headerRow as $i => $h) {
            $h = trim((string) $h);
            $h = $h === '' ? 'Column ' . ($i + 1) : $h;
            // Keep header names unique.
            while (in_array($h, $headers, true)) {
                $h .= '_';
            }
            $headers[] = $h;
        }

        $rows = [];
        foreach ($data as $r) {
            if (count($rows) >= self::MAX_ROWS) {
                break;
            }
            $row = [];
            $blank = true;
            foreach ($headers as $i => $h) {
                $v = isset($r[$i]) ? trim((string) $r[$i]) : '';
                if ($v !== '') {
                    $blank = false;
                }
                $row[$h] = $v;
            }
            if (!$blank) {
                $rows[] = $row;
            }
        }

        return ['headers' => $headers, 'rows' => $rows];
    }

    /** Guess which column holds what, from the header names. */
    public static function guessColumns(array $headers): array
    {
        $find = function (array $needles) use ($headers) {
            foreach ($headers as $h) {
                $l = strtolower($h);
                foreach ($needles as $n) {
                    if (str_contains($l, $n)) {
                        return $h;
                    }
                }
            }

            return null;
        };

        return [
            'phone' => $find(['phone', 'mobile', 'number', 'contact', 'tel', 'msisdn']),
            'name' => $find(['name']),
            'email' => $find(['email', 'e-mail']),
            'message' => $find(['message', 'sms', 'text']),
        ];
    }
}
