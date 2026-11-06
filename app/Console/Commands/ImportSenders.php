<?php

namespace App\Console\Commands;

use App\Models\User;
use App\Services\SenderImporter;
use Illuminate\Console\Command;

class ImportSenders extends Command
{
    protected $signature = 'senders:import
        {--owners= : CSV of ownership claims: name, phone (and optionally status) used to link each sender ID to its customer}
        {--email= : Account that keeps senders with no clear owner (default: the first owner/admin)}
        {--dry-run : Show what would happen without changing anything}';

    protected $description = 'Import the sender IDs from the BMS account and link them to their customers';

    public function handle(SenderImporter $importer): int
    {
        $fallback = $this->option('email')
            ? User::where('email', $this->option('email'))->first()
            : User::where('role', User::ROLE_ADMIN)->orderBy('id')->first();
        if (!$fallback) {
            $this->error('The account that should keep unlinked sender IDs was not found.');

            return self::FAILURE;
        }

        $claims = [];
        if ($file = $this->option('owners')) {
            if (!is_readable($file)) {
                $this->error("Cannot read {$file}");

                return self::FAILURE;
            }
            $fh = fopen($file, 'r');
            $header = array_map(fn ($h) => strtolower(trim(preg_replace('/^\xEF\xBB\xBF/', '', (string) $h))), (array) fgetcsv($fh));
            if (!in_array('name', $header, true) || !in_array('phone', $header, true)) {
                $this->error('The owners file needs "name" and "phone" columns.');

                return self::FAILURE;
            }
            while (($line = fgetcsv($fh)) !== false) {
                if (count($line) >= count($header)) {
                    $claims[] = array_combine($header, array_slice($line, 0, count($header)));
                }
            }
            fclose($fh);
        }

        try {
            $r = $importer->import($fallback, $claims, (bool) $this->option('dry-run'));
        } catch (\Throwable $e) {
            $this->error($e->getMessage());

            return self::FAILURE;
        }

        $this->line($r['dry_run'] ? '<comment>Dry run: nothing was changed.</comment>' : '<info>Import finished.</info>');
        $this->table(['', 'Sender IDs'], [
            ['Listed on mNotify', $r['listed']], ['Created' . ($r['dry_run'] ? ' (would be)' : ''), $r['created']], ['Already here (updated)', $r['updated']],
            ['OTP duplicates skipped', $r['otp_variants_skipped']], ['Linked to a customer', count($r['linked'])], ['Kept with ' . $fallback->name, count($r['kept_with_owner'])],
        ]);
        foreach ($r['linked'] as $l) {
            $this->line("  <info>linked</info>  {$l['name']} -> {$l['user']} ({$l['email']})");
        }
        foreach ($r['kept_with_owner'] as $k) {
            $this->line("  kept    {$k['name']}: {$k['reason']}");
        }

        return self::SUCCESS;
    }
}
