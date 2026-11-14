<?php

namespace App\Console\Commands;

use App\Services\UserImporter;
use Illuminate\Console\Command;

class ImportUsers extends Command
{
    protected $signature = 'users:import
        {file : CSV with name, email, phone, status (optional: sms_balance, sms_bonus)}
        {--with-balances : Turn each account\'s SMS balance + bonus into credits (off by default: this is real value)}
        {--duplicate-emails=suffix : When accounts share an email: "suffix" (name+phone@domain) or "skip"}
        {--dry-run : Show what would happen without changing anything}';

    protected $description = 'Import customer accounts from another platform';

    public function handle(UserImporter $importer): int
    {
        try {
            $r = $importer->import($this->argument('file'), [
                'with_balances' => (bool) $this->option('with-balances'),
                'duplicate_emails' => (string) $this->option('duplicate-emails'),
                'dry_run' => (bool) $this->option('dry-run'),
            ]);
        } catch (\Throwable $e) {
            $this->error($e->getMessage());

            return self::FAILURE;
        }

        $this->line($r['dry_run'] ? '<comment>Dry run: nothing was changed.</comment>' : '<info>Import finished.</info>');
        $this->table(['', 'Accounts'], [
            ['Rows in the file', $r['rows']],
            ['Created' . ($r['dry_run'] ? ' (would be)' : ''), $r['created']],
            ['  of which deactivated', $r['deactivated']],
            ['  of which with a changed email', count($r['email_variants'])],
            ['Already imported earlier', $r['already_imported']],
            ['Same account listed twice (skipped)', $r['same_account_twice']],
            ['Shared email skipped', $r['skipped_shared_email']],
            ['Invalid (no name or bad email)', $r['invalid']],
            ['Credits granted' . ($r['dry_run'] ? ' (would be)' : ''), $r['credits_granted']],
            ['  to this many accounts', $r['accounts_credited']],
            ['  accounts that already had their opening balance', $r['already_carried_over']],
            ['  balance of duplicate listings (not added)', $r['duplicate_balance_ignored']],
        ]);

        if ($r['email_variants']) {
            $this->line('Accounts that share an email got a plus-address:');
            foreach ($r['email_variants'] as $v) {
                $this->line("  {$v['name']}: {$v['original']} -> {$v['used']}");
            }
        }

        return self::SUCCESS;
    }
}
