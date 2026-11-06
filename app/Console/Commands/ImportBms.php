<?php

namespace App\Console\Commands;

use App\Models\User;
use App\Services\BmsImporter;
use Illuminate\Console\Command;

class ImportBms extends Command
{
    protected $signature = 'bms:import
        {--email= : Owner account to import into (default: the first admin)}
        {--history=0 : Also import this many days of message history}
        {--no-contacts : Skip groups and contacts}
        {--no-templates : Skip message templates}
        {--no-senders : Skip sender IDs}
        {--sender=* : Extra sender ID names to look up}';

    protected $description = 'Import groups, contacts, templates, sender IDs and history from the BMS/mNotify account';

    public function handle(BmsImporter $importer): int
    {
        $owner = $this->option('email')
            ? User::where('email', $this->option('email'))->first()
            : User::where('role', User::ROLE_ADMIN)->orderBy('id')->first();
        if (!$owner) {
            $this->error('Owner account not found. Run `php artisan migrate --seed` first.');

            return self::FAILURE;
        }
        $this->info("Importing into {$owner->email}");

        try {
            $stats = $importer->run($owner, [
                'contacts' => !$this->option('no-contacts'),
                'templates' => !$this->option('no-templates'),
                'senders' => !$this->option('no-senders'),
                'history_days' => (int) $this->option('history'),
                'extra_senders' => $this->option('sender'),
            ], fn (string $line) => $this->line($line));
        } catch (\Throwable $e) {
            $this->error($e->getMessage());

            return self::FAILURE;
        }

        foreach ($stats as $k => $v) {
            $this->line(str_pad(str_replace('_', ' ', $k), 22) . $v);
        }

        return self::SUCCESS;
    }
}
