<?php

namespace App\Console\Commands;

use App\Models\SenderId;
use App\Services\SenderVerifier;
use Illuminate\Console\Command;

class VerifySenderIds extends Command
{
    protected $signature = 'senders:verify {--pending : Only check IDs that are not approved yet}';

    protected $description = 'Check every sender ID with mNotify and update its status';

    public function handle(SenderVerifier $verifier): int
    {
        $before = SenderId::pluck('status', 'name');
        $r = $verifier->verifyAll((bool) $this->option('pending'));

        $rows = SenderId::orderBy('name')->get()->map(fn ($s) => [
            $s->name, $before[$s->name] ?? '-', $s->status_label, $s->last_checked_at?->format('d M H:i') ?? 'never',
        ]);
        $this->table(['Sender ID', 'Was', 'Now', 'Checked'], $rows->all());
        $this->info("{$r['checked']} checked, {$r['approved']} approved, {$r['changed']} changed, {$r['failed']} could not be checked.");

        return $r['failed'] > 0 && $r['failed'] === $r['checked'] ? self::FAILURE : self::SUCCESS;
    }
}
