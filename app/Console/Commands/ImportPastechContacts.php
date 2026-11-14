<?php

namespace App\Console\Commands;

use App\Services\PastechContactImporter;
use Illuminate\Console\Command;

class ImportPastechContacts extends Command
{
    protected $signature = 'contacts:import-pastech
        {path : A folder of .json files (one per old account), or a single .json file}
        {--dry-run : Show what would happen without changing anything}';

    protected $description = 'Import each customer\'s contacts and groups from the old Pastech platform into their own account';

    public function handle(PastechContactImporter $importer): int
    {
        $path = $this->argument('path');
        $files = is_dir($path) ? glob(rtrim($path, '/\\') . '/*.json') : (is_file($path) ? [$path] : []);
        sort($files);
        if (!$files) {
            $this->error("No .json files found in {$path}");

            return self::FAILURE;
        }

        $dry = (bool) $this->option('dry-run');
        $totals = ['accounts' => 0, 'matched' => 0, 'groups' => 0, 'new_groups' => 0, 'contacts_listed' => 0, 'contacts' => 0, 'created' => 0, 'updated' => 0, 'invalid' => 0, 'merged' => 0];
        $rows = [];
        $unmatched = [];

        // A file holds one account, or a list of accounts.
        $accounts = [];
        foreach ($files as $file) {
            $data = json_decode((string) file_get_contents($file), true);
            if (!is_array($data)) {
                $this->warn('Skipping unreadable file ' . basename($file));
                continue;
            }
            foreach (array_is_list($data) ? $data : [$data] as $account) {
                if (is_array($account)) {
                    $accounts[] = $account;
                }
            }
        }
        usort($accounts, fn ($a, $b) => (int) ($a['pastech_id'] ?? 0) <=> (int) ($b['pastech_id'] ?? 0));

        foreach ($accounts as $account) {
            $r = $importer->importAccount($account, $dry);
            $totals['accounts']++;
            if (!$r['matched']) {
                $unmatched[] = "{$r['name']} (#{$r['pastech_id']})";
                continue;
            }
            $totals['matched']++;
            foreach (['groups', 'new_groups', 'contacts_listed', 'contacts', 'created', 'updated', 'invalid', 'merged'] as $k) {
                $totals[$k] += $r[$k];
            }
            if ($r['contacts_listed'] || $r['groups']) {
                $rows[] = [\Illuminate\Support\Str::limit($r['name'], 32), $r['groups'], $r['contacts_listed'], $r['contacts'], $r['created'], $r['updated'], $r['invalid']];
            }
        }

        $this->line($dry ? '<comment>Dry run: nothing was changed.</comment>' : '<info>Import finished.</info>');
        $this->table(['Account', 'Groups', 'Listed', 'Unique', 'New', 'Updated', 'Invalid'], $rows);
        $this->table(['', 'Total'], [
            ['Old accounts read', $totals['accounts']], ['Matched to a customer here', $totals['matched']], ['Not matched (skipped)', count($unmatched)],
            ['Groups', $totals['groups'] . ' (' . $totals['new_groups'] . ' new)'], ['Contacts listed on Pastech', $totals['contacts_listed']],
            ['Same number in several groups (merged)', $totals['merged']], ['Invalid numbers skipped', $totals['invalid']],
            ['Contacts' . ($dry ? ' that would be' : '') . ' created', $totals['created']], ['Contacts already here (updated)', $totals['updated']],
        ]);
        if ($unmatched) {
            $this->line('Not matched to any customer here: ' . implode('; ', $unmatched));
        }

        return self::SUCCESS;
    }
}
